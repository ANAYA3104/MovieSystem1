package com.infosys.movieSystem.controller;

import java.util.Collections;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.servlet.ModelAndView;

import com.infosys.movieSystem.bean.MovieUser;
import com.infosys.movieSystem.bean.TicketBooking;
import com.infosys.movieSystem.dao.MovieDao;
import com.infosys.movieSystem.dao.ShowTimeDao;
import com.infosys.movieSystem.dao.TicketBookingDao;
import com.infosys.movieSystem.service.MovieUserService;

@RestController

public class LoginController {
	
	@Autowired
	private MovieUserService service;
	
	@Autowired
	private MovieDao movieDao;
	
	@Autowired
	private ShowTimeDao showTimeDao;
	
	@Autowired
	private TicketBookingDao ticketBookingDao;
	
	@Autowired
	private BCryptPasswordEncoder bCrypt;
	
  
	@GetMapping("/index")
	public ModelAndView showIndexPage() {
		// Customers start with the movies, admins with the dashboard
		if(!service.getRole().equalsIgnoreCase("Admin"))
			return new ModelAndView("redirect:/movieReport");
		List<TicketBooking> tickets=ticketBookingDao.findAll();
		Collections.reverse(tickets);
		List<TicketBooking> sold=tickets.stream().filter(ticket -> !"Cancelled".equals(ticket.getStatus())).toList();
		ModelAndView mv=new ModelAndView("index1");
		mv.addObject("movieCount", movieDao.findAll().size());
		mv.addObject("showTimeCount", showTimeDao.findAll().size());
		mv.addObject("seatsSold", sold.stream().mapToInt(TicketBooking::getNumberOfSeatBooking).sum());
		mv.addObject("sales", sold.stream().mapToDouble(TicketBooking::getAmountPayable).sum());
		mv.addObject("tickets", tickets.stream().limit(5).toList());
		return mv;
	}
	
	@GetMapping("/loginpage")

	 public ModelAndView showLoginPage() {

		 return new ModelAndView("loginPage");

	 }

	 @GetMapping("/loginerror")

	 public ModelAndView showLoginErrorPage() {

		 return new ModelAndView("loginErrorPage");

	 }
	 
	 @GetMapping("/register")
		public ModelAndView showUserRegisterPage() {
			MovieUser user=new MovieUser();
			ModelAndView mv=new ModelAndView("newUserPage");
			mv.addObject("userRecord",user);
			return mv;
		}
	 
	 @PostMapping("/register")
	 public ModelAndView saveNewUser(@ModelAttribute("userRecord") MovieUser user) {
		 // The login page removes spaces around the username, so remove them here too
		 String username=user.getUsername().trim();
		 // Saving an existing username would replace that account and its password
		 if(service.usernameTaken(username)) {
			 ModelAndView mv=new ModelAndView("newUserPage");
			 mv.addObject("error", "This username is already taken. Please choose another one.");
			 return mv;
		 }
		 MovieUser newUser=new MovieUser();
			String encodedPassword = bCrypt.encode(user.getPassword());
			newUser.setName(user.getName());
			newUser.setRole(user.getRole());
			newUser.setEmail(user.getEmail());
			newUser.setUsername(username);
			newUser.setPassword(encodedPassword);
			service.save(newUser);
			return new ModelAndView("loginPage");
	 }



	
	
}
