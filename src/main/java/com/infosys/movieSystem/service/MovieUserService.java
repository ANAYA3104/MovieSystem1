package com.infosys.movieSystem.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.stereotype.Service;

import com.infosys.movieSystem.bean.MovieUser;
import com.infosys.movieSystem.dao.MovieUserRepository;

@Service
public class MovieUserService implements UserDetailsService {
	@Autowired
	private MovieUserRepository repository;
	
	public void save(MovieUser movieUser)
	{
		repository.save(movieUser);
	}
	@Override
	public UserDetails loadUserByUsername(String username) throws UsernameNotFoundException{
		return repository.findById(username)
				.orElseThrow(() -> new UsernameNotFoundException("User not found"));
	}
	
	public boolean usernameTaken(String username) {
		return repository.existsById(username);
	}
	
	// Username of the user who sent this request, spelled as it is saved in the database
	public String getUsername() {
		String username=SecurityContextHolder.getContext().getAuthentication().getName();
		return repository.findSavedUsername(username);
	}
	
	public boolean isAdmin() {
		return "Admin".equalsIgnoreCase(getRole());
	}
	
	// Role of the user who sent this request, so users never share a role
	public String getRole() {
		String username=SecurityContextHolder.getContext().getAuthentication().getName();
		return repository.findById(username).orElseThrow().getRole();
	}
	
	
}
