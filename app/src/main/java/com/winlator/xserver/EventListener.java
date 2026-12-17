package com.winlator.xserver;

import com.winlator.xserver.events.Event;
import com.winlator.xserver.events.MotionNotify;

import java.io.IOException;

public class EventListener {
    public final XClient client;
    public final Bitmask eventMask;

    public EventListener(XClient client, Bitmask eventMask) {
        this.client = client;
        this.eventMask = eventMask;
    }

    public boolean isInterestedIn(int eventId) {
        return eventMask.isSet(eventId);
    }

    public boolean isInterestedIn(Bitmask mask) {
        return this.eventMask.intersects(mask);
    }

    public void sendEvent(Event event) {
        // A game that stopped reading (closing, loading) would block the UI thread here. The next motion has the position.
        if (event instanceof MotionNotify && !client.getOutputStream().clientSocket.isWritable()) return;
        try {
            event.send(client.getSequenceNumber(), client.getOutputStream());
        }
        catch (IOException e) {
            e.printStackTrace();
        }
    }
}
