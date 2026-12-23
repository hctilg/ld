# Lottery Dice

A fun lottery on the GitHub Actions...

Participants’ Telegram numeric IDs and registration transaction IDs are stored in `transactions.txt` in the format `{n}. {trx_id} {usr_id}`.
 The entries are randomly shuffled every hour.

The cost to participate in the draw is only 2 Tether, and the winner will receive 80% of the total funds collected.

Whenever the number of participants exceeds 200, a winner is recorded in the [` WINNERS.md `](WINNERS.md) file, and the list of participants is cleared.

At least 100 people must participate for the draw to begin.

If the required threshold is not reached to determine a winner, no one’s money will be refunded, as the payment was made voluntarily.
