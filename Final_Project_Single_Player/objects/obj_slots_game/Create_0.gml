randomize();

gpu_set_texfilter(false);

// Money and betting
bet = min(100, global.money);
bet_increment = 25;
winnings = 0;

// Three reels
reels = [0, 1, 2];

// Spinning system
spinning = false;
spin_timer = 0;
spin_duration = [60, 100, 140];

symbol_count = 10;

// Display settings
reel_spacing = 200;
symbol_scale = 4;

message = "Place your bet";


// Start spinning
function start_spin() {

    if (spinning) {
        return;
    }

    if (global.money < bet || bet <= 0) {
        message = "Not enough money!";
        return;
    }

    global.money -= bet;

    winnings = 0;
    spinning = true;
    spin_timer = 0;

    message = "Spinning...";
}


// Check the result
function check_result() {

    winnings = 0;

    // Three matching symbols
    if (reels[0] == reels[1] &&
        reels[1] == reels[2]) {

        var payouts = [3, 4, 5, 6, 8, 10, 15, 20, 30, 50];

        winnings = bet * payouts[reels[0]];

        if (reels[0] == 9) {
            message = "JACKPOT! $" + string(winnings);
        }
        else {
            message = "You won $" + string(winnings);
        }
    }

    // Two matching symbols
    else if (reels[0] == reels[1] ||
             reels[1] == reels[2] ||
             reels[0] == reels[2]) {

        winnings = bet;
        message = "Two matches! Bet returned";
    }

    // No matching symbols
    else {
        message = "No match! You lose!";
    }

    // Add winnings to global money
    global.money += winnings;

    // Adjust bet based on remaining money
    bet = min(bet, global.money);
}