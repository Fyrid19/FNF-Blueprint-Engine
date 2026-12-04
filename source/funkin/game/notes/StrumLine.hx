package funkin.game.notes;

import funkin.game.notes.NoteNew as Note;
import funkin.game.notes.SustainTrail;

import flixel.util.FlxSort;

class StrumLine extends FlxTypedGroup<StrumNote> {
	public var scrollSpeed:Float = 2;
	public var playerStrum:Bool = false;
	public var downScroll:Bool = false;
	
	public var strumID:Int = 0;
	
	public var unspawnNotes:Array<Note> = [];
	
	public var parentChar:Character = null;
	public var extraChars:Map<String, Character> = [];
	
	public var mania:Int = 4;
	
	public function new(scrollSpeed:Float = 1.0, playerStrum:Bool = false, ?downScroll:Bool) {
		super();
		
		this.scrollSpeed = scrollSpeed;
		this.playerStrum = playerStrum;
		this.downScroll = downScroll != null ? downScroll : FunkinData.data.get('downScroll');
		
		unspawnNotes = new Array<Note>();
		
		for (i in 0...3) {
			var strumNote:StrumNote = new StrumNote(i);
			strumNote.x += Note.swagWidth * i;
			strumNote.ID = i;
			add(strumNote);
		}
	}
	
	public function addNotes(notes:Array<Note>) {
		for (note in notes) {
			var strumTime:Float = note.strumTime;
			var noteIndex:Int = note.noteIndex;
			var playerNote:Bool = note.playerNote;
			var hasSustain:Bool = note.hasSustain;
			var sustainLength:Float = note.sustainLength;
			var noteType:Int = note.noteTypeID;
			
			// player note? in MY cpu strum?
			// im the old strum, i want normal notes!
			if (playerNote != playerStrum) playerNote = playerStrum;
			
			// cant have a sustain note with no length
			if (hasSustain && sustainLength == 0) hasSustain = false;
			sustainLength = sustainLength / Conductor.stepCrochet;
			
			// not sure if this causes like memory leaks or anything
			var newNote:Note = new Note(strumTime, noteIndex, hasSustain, noteType, this);
			newNote.scrollFactor.set();
			unspawnNotes.push(newNote);
		}
	}
	
	public function playAnim(dir:Direction, animName:String) {
		for (note in members) if (note.ID == dir) {
			note.animation.play(animName);
		}
	}
}
