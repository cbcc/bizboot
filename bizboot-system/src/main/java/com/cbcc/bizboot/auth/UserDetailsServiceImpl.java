package com.cbcc.bizboot.auth;

import com.cbcc.bizboot.entity.Menu;
import com.cbcc.bizboot.entity.User;
import com.cbcc.bizboot.enums.MenuType;
import com.cbcc.bizboot.repository.UserRepository;
import com.cbcc.bizboot.service.MenuService;
import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.stereotype.Service;

import java.text.MessageFormat;
import java.util.List;
import java.util.Objects;

@Service
public class UserDetailsServiceImpl implements UserDetailsService {

    private final MenuService menuService;

    private final UserRepository userRepository;

    public UserDetailsServiceImpl(MenuService menuService, UserRepository userRepository) {
        this.menuService = menuService;
        this.userRepository = userRepository;
    }

    @Override
    public UserDetails loadUserByUsername(String username) throws UsernameNotFoundException {
        User user = userRepository.findByUsername(username)
                .orElseThrow(() -> new UsernameNotFoundException(MessageFormat.format("用户不存在. username = {0}", username)));

        List<String> auths = menuService.findByUserId(user.getId())
                .stream().filter(menu -> Objects.equals(menu.getType(), MenuType.BUTTON.key()))
                .map(Menu::getAuths).distinct().toList();

        List<SimpleGrantedAuthority> authorities = auths.stream().map(SimpleGrantedAuthority::new).toList();

        return org.springframework.security.core.userdetails.User
                .withUsername(user.getUsername())
                .password(user.getPassword())
                .authorities(authorities)
                .disabled(!user.getEnabled())
                .build();
    }
}
