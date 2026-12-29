package com.infosys.movieSystem.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.infosys.movieSystem.bean.MovieShow;
import com.infosys.movieSystem.bean.MovieShowEmbed;
import com.infosys.movieSystem.bean.ShowTime;
import com.infosys.movieSystem.bean.TicketBooking;
import com.infosys.movieSystem.dao.MovieShowRepository;
import com.infosys.movieSystem.dao.ShowTimeDao;
import com.infosys.movieSystem.dao.TicketBookingDao;

@Service
public class TicketCancelService {

	@Autowired
	private TicketBookingDao ticketBookingDao;

	@Autowired
	private ShowTimeDao showTimeDao;

	@Autowired
	private MovieShowRepository movieShowRepository;

	// Saves the ticket and the seats together. Returns false if the ticket was already cancelled.
	@Transactional
	public boolean cancel(TicketBooking ticket) {
		if ("Cancelled".equals(ticket.getStatus())) {
			return false;
		}
		ticket.setStatus("Cancelled");
		ticketBookingDao.save(ticket);
		giveSeatsBack(ticket);
		return true;
	}

	private void giveSeatsBack(TicketBooking ticket) {
		ShowTime showTime = showTimeDao.getShowTime(ticket.getShowTimeName());
		// Tickets booked by an older version have no movie id
		if (ticket.getMovieId() == null || showTime == null) {
			return;
		}
		MovieShowEmbed id = new MovieShowEmbed(ticket.getMovieId(), showTime.getShowTimeId());
		MovieShow show = movieShowRepository.findById(id).orElse(null);
		if (show == null) {
			return; // the admin has removed this show
		}
		int seats = ticket.getNumberOfSeatBooking();
		// never below 0, because the admin can reset a show after tickets were booked
		if ("royal".equalsIgnoreCase(ticket.getSeatType())) {
			show.setRoyalBooked(Math.max(0, show.getRoyalBooked() - seats));
		} else {
			show.setPremierBooked(Math.max(0, show.getPremierBooked() - seats));
		}
		movieShowRepository.save(show);
	}
}
