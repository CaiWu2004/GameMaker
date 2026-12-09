/// Obj_Credits - Create
// Reads the credit files from Included Files (datafiles) and builds a
// scrolling credits roll that is centred in the room.

// Always sit in the centre of the room, wherever the instance was placed
x = room_width  / 2;
y = room_height / 2;

// ----- Settings -----
text_width   = room_width - 200; // max width of a line before it wraps
line_sep     = -1;               // default line spacing for wrapped text
scroll_speed = 1;                // normal scroll speed (pixels per step)
fast_speed   = 8;                // speed while holding Space / Down
start_delay  = game_get_speed(gamespeed_fps) * 2; // pause on the title (2 sec)
fade_size    = 100;              // fade distance at the top and bottom edges
credit_files = ["credits.txt", "credits2.txt", "credits3.txt"];
// --------------------

lines        = [];
total_height = 0;
scroll       = 0;
timer        = start_delay;
finished     = false;

// Add one line of credits. _gap is extra space above the line.
add_line = function(_text, _scale, _col, _gap) {
	var _h = string_height_ext(_text, line_sep, text_width / _scale) * _scale;
	total_height += _gap;
	array_push(lines, { text: _text, scale: _scale, col: _col, yoff: total_height, h: _h });
	total_height += _h + 4;
}

// ----- Opening -----
draw_set_font(-1);
add_line("CREDITS", 4, c_yellow, 0);
add_line("The Life of a Gambler", 2, c_white, 10);
add_line("Made by Harry Wu, Ryan Liao, Tony S.", 1.5, c_ltgray, 10);
add_line("Character art from the Liberated Pixel Cup (LPC) - OpenGameArt.org", 1.25, c_ltgray, 30);

// ----- Read each credit file -----
for (var i = 0; i < array_length(credit_files); i++) {
	var _file = credit_files[i];
	add_line("Character Sprites - Set " + string(i + 1), 2.5, c_yellow, 80);

	if (!file_exists(_file)) {
		add_line("(missing file: " + _file + ")", 1, c_red, 10);
		continue;
	}

	var _f = file_text_open_read(_file);
	var _section = "";

	while (!file_text_eof(_f)) {
		var _raw = file_text_readln(_f);
		_raw = string_replace_all(_raw, "\r", "");
		_raw = string_replace_all(_raw, "\n", "");
		var _txt = string_trim(_raw);
		if (_txt == "") continue;

		var _first = string_char_at(_raw, 1);

		// No indent = the sprite part this entry is for (e.g. body/bodies/male/walk.png)
		if (_first != "\t" && _first != " ") {
			add_line(_txt, 1.5, c_orange, 40);
			_section = "";
		}
		else if (string_pos("- Note:", _txt) == 1) {
			add_line(string_trim(string_delete(_txt, 1, 7)), 1, c_ltgray, 6);
		}
		else if (_txt == "- Licenses:" || _txt == "- Authors:" || _txt == "- Links:") {
			_section = string_copy(_txt, 3, string_length(_txt) - 3);
			add_line(_section, 1.25, c_aqua, 12);
		}
		else if (string_pos("- ", _txt) == 1) {
			var _item = string_delete(_txt, 1, 2);
			var _col  = (_section == "Links") ? c_gray : c_white;
			add_line(_item, (_section == "Authors") ? 1.25 : 1, _col, 0);
		}
		else {
			add_line(_txt, 1, c_white, 0);
		}
	}
	file_text_close(_f);
}

// ----- Ending -----
add_line("Thanks for playing!", 3, c_yellow, 120);

// The roll stops once this last line reaches the centre of the room
end_scroll = lines[array_length(lines) - 1].yoff;