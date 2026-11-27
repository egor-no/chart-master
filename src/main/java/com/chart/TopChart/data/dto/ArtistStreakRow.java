package com.chart.TopChart.data.dto;

import java.time.DayOfWeek;
import java.time.LocalDate;
import java.time.temporal.ChronoUnit;
import java.time.temporal.TemporalAdjusters;

public class ArtistStreakRow {

    private final String artist;
    private final LocalDate startDate;
    private LocalDate endDate;
    private int charts;
    private boolean active;

    public ArtistStreakRow(String artist, LocalDate startDate) {
        this.artist = artist;
        this.startDate = startDate;
        this.endDate = startDate;
        this.charts = 1;
    }

    public void extend(LocalDate date) {
        this.endDate = date;
        this.charts++;
    }

    public long getWeeks() {
        LocalDate startWeek = startDate.with(
                TemporalAdjusters.previousOrSame(DayOfWeek.MONDAY));

        LocalDate endWeek = endDate.with(
                TemporalAdjusters.previousOrSame(DayOfWeek.MONDAY));

        return ChronoUnit.WEEKS.between(startWeek, endWeek) + 1;
    }

    public String getArtist() {
        return artist;
    }

    public LocalDate getStartDate() {
        return startDate;
    }

    public LocalDate getEndDate() {
        return endDate;
    }

    public int getCharts() {
        return charts;
    }

    public boolean isActive() {
        return active;
    }

    public void setActive(boolean active) {
        this.active = active;
    }
}