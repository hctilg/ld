# Lottery Dice

[![Actions monitor](https://github.com/hctilg/ld/actions/workflows/lottery.yml/badge.svg)](https://github.com/hctilg/ld/actions/workflows/lottery.yml)

A fun lottery on the GitHub Actions...

Participants’ Telegram numeric IDs and registration transaction IDs are stored in `transactions.txt` in the format `{n}. {trx_id} {usr_id}`.
 The entries are randomly shuffled every hour.

The cost to participate in the draw is only 2 Tether, and the winner will receive 80% of the total funds collected.

Whenever the number of participants exceeds 200, a winner is recorded in the [` WINNERS.md `](WINNERS.md) file, and the list of participants is cleared.

### Note

To allow the action to perform commits, go to Settings → Actions → General → Workflow permissions in your repository settings and enable the "Read and write permissions" option.
