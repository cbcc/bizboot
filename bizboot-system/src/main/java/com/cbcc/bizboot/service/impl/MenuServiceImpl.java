package com.cbcc.bizboot.service.impl;

import com.cbcc.bizboot.entity.Menu;
import com.cbcc.bizboot.entity.RoleMenu;
import com.cbcc.bizboot.entity.UserRole;
import com.cbcc.bizboot.entity.dto.MenuQueryDTO;
import com.cbcc.bizboot.exception.BadRequestException;
import com.cbcc.bizboot.repository.MenuRepository;
import com.cbcc.bizboot.repository.RoleMenuRepository;
import com.cbcc.bizboot.repository.UserRoleRepository;
import com.cbcc.bizboot.service.MenuService;
import com.cbcc.bizboot.util.BeanUtils;
import org.springframework.data.domain.Example;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.text.MessageFormat;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

@Service
public class MenuServiceImpl implements MenuService {

    private final MenuRepository menuRepository;

    private final UserRoleRepository userRoleRepository;

    private final RoleMenuRepository roleMenuRepository;

    public MenuServiceImpl(MenuRepository menuRepository, UserRoleRepository userRoleRepository, RoleMenuRepository roleMenuRepository) {
        this.menuRepository = menuRepository;
        this.userRoleRepository = userRoleRepository;
        this.roleMenuRepository = roleMenuRepository;
    }

    @Override
    public List<Menu> find(MenuQueryDTO menuQueryDTO) {
        Menu menu = BeanUtils.newAndCopy(menuQueryDTO, Menu.class);
        return menuRepository.findAll(Example.of(menu));
    }

    @Override
    public List<Menu> findByUserId(long userId) {
        // 查询用户角色
        List<Long> roleIds = userRoleRepository.findByUserId(userId)
                .stream().map(UserRole::getRoleId).toList();
        if (roleIds.isEmpty()) {
            return List.of();
        }
        // 查询角色菜单
        List<Long> menuIds = roleMenuRepository.findByRoleIdIn(roleIds)
                .stream().map(RoleMenu::getMenuId).distinct().toList();
        if (menuIds.isEmpty()) {
            return List.of();
        }

        return menuRepository.findAllById(menuIds);
    }

    @Override
    public Menu get(long id) {
        return menuRepository.findById(id)
                .orElseThrow(() -> new BadRequestException(MessageFormat.format("菜单不存在. id = {0}", id)));
    }

    @Override
    public Menu create(Menu menu) {
        return menuRepository.save(menu);
    }

    @Override
    public void update(Menu menu) {
        Optional<Menu> optionalMenu = menuRepository.findById(menu.getId());
        if (optionalMenu.isEmpty()) {
            throw new BadRequestException(MessageFormat.format("菜单不存在. id = {0}", menu.getId()));
        }
        Menu menuToUpdate = optionalMenu.get();
        BeanUtils.copyProperties(menu, menuToUpdate);
        menuRepository.save(menuToUpdate);
    }

    @Override
    @Transactional
    public void delete(long id) {
        boolean existed = menuRepository.existsById(id);
        if (!existed) {
            return;
        }
        List<Long> menuIds = findSubMenuIds(id);
        menuIds.add(id);
        menuRepository.deleteAllById(menuIds);
    }

    /**
     * 根据菜单 id 查找所有子菜单 id
     */
    private List<Long> findSubMenuIds(long id) {
        List<Long> subMenuIds = menuRepository.findIdsByParentId(id);
        List<Long> allSubMenuIds = new ArrayList<>(subMenuIds);
        for (long subMenuId : subMenuIds) {
            allSubMenuIds.addAll(findSubMenuIds(subMenuId));
        }
        return allSubMenuIds;
    }
}
