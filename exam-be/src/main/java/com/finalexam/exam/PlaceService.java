package com.finalexam.exam;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
@RequiredArgsConstructor
public class PlaceService {
    private final PlaceRepository repo;

    public List<Place> getAllPlace() {
        return repo.findAll();
    }
}
