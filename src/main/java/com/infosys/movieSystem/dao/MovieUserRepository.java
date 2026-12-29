package com.infosys.movieSystem.dao;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import com.infosys.movieSystem.bean.MovieUser;

public interface MovieUserRepository extends JpaRepository<MovieUser, String> {
	
	// MySQL accepts "Riya" and "riya" as the same user, so read the saved spelling
	@Query("SELECT u.username FROM MovieUser u WHERE u.username = ?1")
	public String findSavedUsername(String username);
}
