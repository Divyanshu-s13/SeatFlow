

package com.divyanshu.quicktix.repository;


import com.divyanshu.quicktix.entity.Venue;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;



@Repository
public interface VenueRepository extends JpaRepository<Venue, Long> {

    List<Venue> findByOrganizerId(Long organizerId);
    List<Venue> findByNameContainingIgnoreCase(String name);
}
