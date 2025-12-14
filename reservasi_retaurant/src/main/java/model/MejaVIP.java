package model;

public class MejaVIP extends Meja {
    private int biaya;

    public MejaVIP(int biaya) {
        this.biaya = biaya;
    }

    @Override
    public int getBiayaReservasi() {
        return biaya;
    }
}
