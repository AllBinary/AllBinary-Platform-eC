/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
// package org.allbinary.game.commands
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "NullUtil"
import "Command"
import "StringUtil"
import "CommonStrings"
import "CanvasStrings"

public class GameCommandsFactory : JObject
{
public:
   Command TOGGLE_FULLSCREEN;
   Command TOGGLE_KEYBOARD;
   Command SET_MENU_DISPLAYABLE;
   Command APPLICATION_UPDATE;
   Command DISPLAY_ABOUT;
   Command OPEN_WEB_URL;
   Command CLOSE_OPTIONS;
   Command DISPLAY_OPTIONS;
   Command START_TRACE;
   Command STOP_TRACE;
   Command DEFAULT_OPTIONS;
   Command SHOW_GAME_CANVAS;
   Command CLOSE_AND_SHOW_GAME_CANVAS;
   Command QUIT_COMMAND;
   Command RESTART_COMMAND;
   Command DISPLAY_SAVE_FORM;
   Command SAVE;
   Command DISPLAY_LOAD_FORM;
   Command LOAD_FILE;
   Command DELETE_FILE;
   Command EXIT_COMMAND;
   Command EXIT_WITHOUT_PROGRESS_COMMAND;
   Command START_COMMAND;
   Command CONTINUE_COMMAND;
   Command SELECT_COMMAND;
   Command FEATURE_UPDATE;
   Command BUY_COMMAND;

   void jfields_GameCommandsFactory()
   {
      StringUtil jtemp3;
      StringUtil jtemp4;
      StringUtil jtemp5;
      CommonStrings jtemp6;
      StringUtil jtemp7;
      CanvasStrings jtemp8;
      StringUtil jtemp9;
      StringUtil jtemp10;
      StringUtil jtemp11;
      CanvasStrings jtemp12;
      StringUtil jtemp13;
      StringUtil jtemp14;
      StringUtil jtemp15;
      StringUtil jtemp16;
      StringUtil jtemp17;
      StringUtil jtemp18;
      StringUtil jtemp19;
      StringUtil jtemp20;
      StringUtil jtemp21;
      StringUtil jtemp22;
      StringUtil jtemp23;
      StringUtil jtemp24;
      StringUtil jtemp25;
      StringUtil jtemp26;
      StringUtil jtemp27;
      CommonStrings jtemp28;
      StringUtil jtemp29;
      StringUtil jtemp30;
      StringUtil jtemp31;
      StringUtil jtemp32;
      StringUtil jtemp33;
    jtemp3 = StringUtil_getInstance();
    this.TOGGLE_FULLSCREEN = (Command { }).jinit_Command_4(JR_lit("Toggle FullScreen"), jtemp3.EMPTY_STRING, (Command_jclinit(), Command_SCREEN), 1);
    jtemp4 = StringUtil_getInstance();
    this.TOGGLE_KEYBOARD = (Command { }).jinit_Command_4(JR_lit("Keyboard"), jtemp4.EMPTY_STRING, (Command_jclinit(), Command_SCREEN), 1);
    jtemp5 = StringUtil_getInstance();
    this.SET_MENU_DISPLAYABLE = (Command { }).jinit_Command_4(JR_lit("Set Menu Displayable"), jtemp5.EMPTY_STRING, (Command_jclinit(), Command_SCREEN), 1);
    jtemp6 = CommonStrings_getInstance();
    jtemp7 = StringUtil_getInstance();
    this.APPLICATION_UPDATE = (Command { }).jinit_Command_4(jtemp6.UPDATE, jtemp7.EMPTY_STRING, (Command_jclinit(), Command_SCREEN), 1);
    jtemp8 = CanvasStrings_getInstance();
    jtemp9 = StringUtil_getInstance();
    this.DISPLAY_ABOUT = (Command { }).jinit_Command_4(jtemp8.ABOUT, jtemp9.EMPTY_STRING, (Command_jclinit(), Command_SCREEN), 2);
    jtemp10 = StringUtil_getInstance();
    this.OPEN_WEB_URL = (Command { }).jinit_Command_4(JR_lit("Open Web URL"), jtemp10.EMPTY_STRING, (Command_jclinit(), Command_SCREEN), 2);
    jtemp11 = StringUtil_getInstance();
    this.CLOSE_OPTIONS = (Command { }).jinit_Command_4(JR_lit("Back"), jtemp11.EMPTY_STRING, (Command_jclinit(), Command_SCREEN), 1);
    jtemp12 = CanvasStrings_getInstance();
    jtemp13 = StringUtil_getInstance();
    this.DISPLAY_OPTIONS = (Command { }).jinit_Command_4(jtemp12.OPTIONS, jtemp13.EMPTY_STRING, (Command_jclinit(), Command_SCREEN), 2);
    jtemp14 = StringUtil_getInstance();
    this.START_TRACE = (Command { }).jinit_Command_4(JR_lit("Start Trace"), jtemp14.EMPTY_STRING, (Command_jclinit(), Command_SCREEN), 1);
    jtemp15 = StringUtil_getInstance();
    this.STOP_TRACE = (Command { }).jinit_Command_4(JR_lit("Stop Trace"), jtemp15.EMPTY_STRING, (Command_jclinit(), Command_SCREEN), 1);
    jtemp16 = StringUtil_getInstance();
    this.DEFAULT_OPTIONS = (Command { }).jinit_Command_4(JR_lit("Default"), jtemp16.EMPTY_STRING, (Command_jclinit(), Command_SCREEN), 1);
    jtemp17 = StringUtil_getInstance();
    this.SHOW_GAME_CANVAS = (Command { }).jinit_Command_4(JR_lit("Back to Game"), jtemp17.EMPTY_STRING, (Command_jclinit(), Command_SCREEN), 1);
    jtemp18 = StringUtil_getInstance();
    this.CLOSE_AND_SHOW_GAME_CANVAS = (Command { }).jinit_Command_4(JR_lit("Back"), jtemp18.EMPTY_STRING, (Command_jclinit(), Command_SCREEN), 1);
    jtemp19 = StringUtil_getInstance();
    this.QUIT_COMMAND = (Command { }).jinit_Command_4(JR_lit("Quit"), jtemp19.EMPTY_STRING, (Command_jclinit(), Command_STOP), 1);
    jtemp20 = StringUtil_getInstance();
    this.RESTART_COMMAND = (Command { }).jinit_Command_4(JR_lit("Restart"), jtemp20.EMPTY_STRING, (Command_jclinit(), Command_SCREEN), 0);
    jtemp21 = StringUtil_getInstance();
    this.DISPLAY_SAVE_FORM = (Command { }).jinit_Command_4(JR_lit("Save To"), jtemp21.EMPTY_STRING, (Command_jclinit(), Command_SCREEN), 3);
    jtemp22 = StringUtil_getInstance();
    this.SAVE = (Command { }).jinit_Command_4(JR_lit("Save"), jtemp22.EMPTY_STRING, (Command_jclinit(), Command_SCREEN), 3);
    jtemp23 = StringUtil_getInstance();
    this.DISPLAY_LOAD_FORM = (Command { }).jinit_Command_4(JR_lit("Load"), jtemp23.EMPTY_STRING, (Command_jclinit(), Command_SCREEN), 3);
    jtemp24 = StringUtil_getInstance();
    this.LOAD_FILE = (Command { }).jinit_Command_4(JR_lit("Load File"), jtemp24.EMPTY_STRING, (Command_jclinit(), Command_SCREEN), 3);
    jtemp25 = StringUtil_getInstance();
    this.DELETE_FILE = (Command { }).jinit_Command_4(JR_lit("Delete File"), jtemp25.EMPTY_STRING, (Command_jclinit(), Command_SCREEN), 1);
    jtemp26 = StringUtil_getInstance();
    this.EXIT_COMMAND = (Command { }).jinit_Command_4(JR_lit("Exit"), jtemp26.EMPTY_STRING, (Command_jclinit(), Command_EXIT), 2);
    jtemp27 = StringUtil_getInstance();
    this.EXIT_WITHOUT_PROGRESS_COMMAND = (Command { }).jinit_Command_4(JR_lit("Exit Without Progress"), jtemp27.EMPTY_STRING, (Command_jclinit(), Command_EXIT), 2);
    jtemp28 = CommonStrings_getInstance();
    jtemp29 = StringUtil_getInstance();
    this.START_COMMAND = (Command { }).jinit_Command_4(jtemp28.START, jtemp29.EMPTY_STRING, (Command_jclinit(), Command_SCREEN), 1);
    jtemp30 = StringUtil_getInstance();
    this.CONTINUE_COMMAND = (Command { }).jinit_Command_4(JR_lit("Continue"), jtemp30.EMPTY_STRING, (Command_jclinit(), Command_SCREEN), 1);
    jtemp31 = StringUtil_getInstance();
    this.SELECT_COMMAND = (Command { }).jinit_Command_4(JR_lit("Select"), jtemp31.EMPTY_STRING, (Command_jclinit(), Command_SCREEN), 1);
    jtemp32 = StringUtil_getInstance();
    this.FEATURE_UPDATE = (Command { }).jinit_Command_4(JR_lit("Feature Update"), jtemp32.EMPTY_STRING, (Command_jclinit(), Command_SCREEN), 1);
    jtemp33 = StringUtil_getInstance();
    this.BUY_COMMAND = (Command { }).jinit_Command_4(JR_lit("BUY"), jtemp33.EMPTY_STRING, (Command_jclinit(), Command_SCREEN), 1);
   }
   GameCommandsFactory jinit_GameCommandsFactory_0()
   {
      jinit_JObject_0();
      jfields_GameCommandsFactory();
      {
      }
      return this;
   }
};

JObject GameCommandsFactory_instance;

void GameCommandsFactory_jclinit()
{
   static bool jdone = false;
      NullUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = NullUtil_getInstance();
    
   GameCommandsFactory_instance = jtemp1.NULL_OBJECT;
}

GameCommandsFactory GameCommandsFactory_getInstance()
{
      NullUtil jtemp2;
        jtemp2 = NullUtil_getInstance();
        if ((GameCommandsFactory_jclinit(), GameCommandsFactory_instance) == jtemp2.NULL_OBJECT) {
            GameCommandsFactory_instance = (GameCommandsFactory { }).jinit_GameCommandsFactory_0();
        }
        return ((GameCommandsFactory)((GameCommandsFactory_jclinit(), GameCommandsFactory_instance)));
}


