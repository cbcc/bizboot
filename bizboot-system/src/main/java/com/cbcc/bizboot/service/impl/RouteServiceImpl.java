package com.cbcc.bizboot.service.impl;

import com.cbcc.bizboot.component.UserInfoHolder;
import com.cbcc.bizboot.entity.Menu;
import com.cbcc.bizboot.entity.User;
import com.cbcc.bizboot.entity.vo.Route;
import com.cbcc.bizboot.service.MenuService;
import com.cbcc.bizboot.service.RouteService;
import com.cbcc.bizboot.service.UserService;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class RouteServiceImpl implements RouteService {

    private final UserInfoHolder userInfoHolder;

    private final UserService userService;

    private final MenuService menuService;

    public RouteServiceImpl(UserInfoHolder userInfoHolder, UserService userService, MenuService menuService) {
        this.userInfoHolder = userInfoHolder;
        this.userService = userService;
        this.menuService = menuService;
    }

    @Override
    public List<Route> getByCurrentUser() {
        String username = userInfoHolder.getUserInfo().getUsername();
        User user = userService.findByUsername(username);
        List<Menu> menus = menuService.findByUserId(user.getId());
        return new RouteBuilder(menus).build();
    }
}
