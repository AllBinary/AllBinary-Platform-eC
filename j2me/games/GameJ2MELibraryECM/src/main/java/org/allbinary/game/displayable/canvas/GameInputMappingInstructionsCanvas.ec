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
// package org.allbinary.game.displayable.canvas
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "GameCommandCanvas"
import "Command"
import "StringUtil"
import "DrawStringUtil"
import "ColorFillBasePaintable"
import "Anchor"
import "ColorFillPaintableFactory"
import "CommandListener"
import "AllBinaryGameLayerManager"
import "Graphics"

public class GameInputMappingInstructionsCanvas : GameCommandCanvas
{
public:
   DrawStringUtil drawStringUtil;
   JString TITLE;
   JString * instructions;
   ColorFillBasePaintable colorFillPaintable;
   int anchor;

   void jfields_GameInputMappingInstructionsCanvas()
   {
      StringUtil jtemp3;
    this.drawStringUtil = DrawStringUtil_getInstance();
    this.TITLE = JR_lit("Input Instructions");
    jtemp3 = StringUtil_getInstance();
    this.instructions = ((JString *) JR_arrayOfRef(15, JR_lit("Add Input Mapping:"), JR_lit("1. Select the desired action by generating a currently defined input for a given action."), JR_lit("(Example: Press the '1' key to select the Fire action)"), JR_lit("2. Make the newly desired input for the selected action."), JR_lit("(Example: Press 'f' to add it to the selected action)"), JR_lit("Note: If the input is already mapped to another action then it will not be added. You"), JR_lit("will need to deleted from the other action before adding it to another."), JR_lit("Warning: Not all keys map for a given platform and show as Unknown."), jtemp3.EMPTY_STRING, JR_lit("Remove Input Mapping:"), JR_lit("1. Select the desired action by generating a currently defined input for a given action."), JR_lit("(Example: Press the key '1' to select the Fire action)"), JR_lit("2. Select a mapped input for the selected action."), JR_lit("(Example: Press the key '1' to select the '1' key input for the selected Fire action)"), JR_lit("3. Press the Delete Key.")));
    this.anchor = (Anchor_jclinit(), Anchor_TOP_LEFT);
   }
   GameInputMappingInstructionsCanvas jinit_GameInputMappingInstructionsCanvas_2(JObject commandListener, AllBinaryGameLayerManager allBinaryGameLayerManager)
   {
      ColorFillPaintableFactory jtemp4;
      {
        jinit_GameCommandCanvas_4(commandListener, (GameInputMappingInstructionsCanvas_jclinit(), GameInputMappingInstructionsCanvas_NAME), allBinaryGameLayerManager.getBackgroundBasicColor(), allBinaryGameLayerManager.getForegroundBasicColor());
        jfields_GameInputMappingInstructionsCanvas();
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        jtemp4 = ColorFillPaintableFactory_getInstance();
        this.colorFillPaintable = jtemp4.getInstance2(allBinaryGameLayerManager.getBackgroundBasicColor(), false);
      }
      return this;
   }
   virtual void initCommands(JObject cmdListener)
   {
        this.removeAllCommands();
        this.addCommand_1_Command((GameInputMappingInstructionsCanvas_jclinit(), GameInputMappingInstructionsCanvas_CLOSE));
        this.setCommandListener_1_CommandListener(cmdListener);
   }
   virtual void paint_1_Graphics(Graphics graphics)
   {
      Font jtemp5;
        int halfWidth;
        int beginWidth;
        this.myFontProcessor.process(graphics);
        this.colorFillPaintable.paint(graphics);
        halfWidth = this.displayInfo.getLastHalfWidth();
        jtemp5 = graphics.getFont_0();
        beginWidth = (jtemp5.stringWidth_1_String(this.TITLE) >> 1);
        graphics.setColor_1_int(this.foregroundColor);
        graphics.drawString_4_Stringintintint(this.TITLE, halfWidth - beginWidth, this.fontHeight, this.anchor);
        this.drawStringUtil.drawCenterStrings(graphics, (void *)(this.instructions), this.displayInfo.getLastWidth(), this.fontHeight, halfWidth, 3 * this.fontHeight);
        GameCommandCanvas::paint_1_Graphics(graphics);
   }
};

Command GameInputMappingInstructionsCanvas_DISPLAY;
Command GameInputMappingInstructionsCanvas_CLOSE;
JString GameInputMappingInstructionsCanvas_NAME;

void GameInputMappingInstructionsCanvas_jclinit()
{
   static bool jdone = false;
      StringUtil jtemp1;
      StringUtil jtemp2;
   if (jdone) return;
   jdone = true;
   jtemp1 = StringUtil_getInstance();
    
   GameInputMappingInstructionsCanvas_DISPLAY = (Command { }).jinit_Command_4(JR_lit("Help"), jtemp1.EMPTY_STRING, (Command_jclinit(), Command_SCREEN), 1);
   jtemp2 = StringUtil_getInstance();
    
   GameInputMappingInstructionsCanvas_CLOSE = (Command { }).jinit_Command_4(JR_lit("Close"), jtemp2.EMPTY_STRING, (Command_jclinit(), Command_SCREEN), 1);
   
   GameInputMappingInstructionsCanvas_NAME = JR_lit("GameInputMappingInstructionsCanvas");
}


