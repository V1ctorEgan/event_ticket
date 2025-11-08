/*
/// Module: ticket_project
module ticket_project::ticket_project;
*/
// For Move coding conventions, see
// https://docs.sui.io/concepts/sui-move-concepts/conventions
module eventticket::event_ticket {
    use sui::event;
    use std::ascii;

    public struct TicketEvent has copy, drop {
        event_name: ascii::String,
        seat_number: u64,
        owner: address,
    }

    public struct Ticket has key, store {
        id: UID,
        event_name: ascii::String,
        seat_number: u64,
    }

    public fun emit_ticket_event(
        event_name: ascii::String,
        seat_number: u64,
        owner: address
    ) {
        event::emit(TicketEvent {
            event_name,
            seat_number,
            owner,
        });
    }

    public fun transfer_owner(
        ticket: Ticket,
        new_owner: address,
        ctx: &mut TxContext
    ) {
        let _sender = ctx.sender();
        emit_ticket_event(
            ticket.event_name,
            ticket.seat_number,
            new_owner
        );
        sui::transfer::public_transfer(ticket, new_owner);
    }
}