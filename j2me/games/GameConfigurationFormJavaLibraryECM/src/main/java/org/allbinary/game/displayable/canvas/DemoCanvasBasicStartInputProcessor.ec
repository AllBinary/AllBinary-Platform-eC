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
import "BasicMenuInputProcessor"
import "BasicArrayList"
import "RunnableCanvas"
import "GameKeyEvent"
import "StringMaker"
import "StringUtil"
import "GameInputStrings"
import "GameCommandsFactory"
import "NullCanvas"

public class DemoCanvasBasicStartInputProcessor : BasicMenuInputProcessor
{
public:
   DemoCanvasBasicStartInputProcessor jinit_DemoCanvasBasicStartInputProcessor_2(BasicArrayList gameKeyEventList, RunnableCanvas gameCanvas)
   {
      {
        jinit_BasicMenuInputProcessor_3(gameKeyEventList, -1, gameCanvas);
      }
      return this;
   }
   virtual int processInputList()
   {
      StringMaker jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
      StringUtil jtemp4;
      GameInputStrings jtemp5;
      JObject jtemp6;
      MyCanvas jtemp7;
      GameCommandsFactory jtemp8;
        BasicArrayList list;
        int size;
        GameKeyEvent gameKeyEvent;
        list = this.getGameKeyEventList();
        size = list.size();
        gameKeyEvent = null;
        { int index; for (index = 0; index < size; index++) {
            gameKeyEvent = ((GameKeyEvent)(list.objectArray[JR_index((void *)(list.objectArray), index)]));
            jtemp4 = StringUtil_getInstance();
            jtemp3 = (StringMaker { }).jinit_StringMaker_0();
            jtemp2 = jtemp3.append(JR_lit("Start GameKey: "));
            jtemp1 = jtemp2.append(jtemp4.toString1(gameKeyEvent));
            jtemp5 = GameInputStrings_getInstance();
            this.logUtil.putF(jtemp1.toString(), this, jtemp5.PROCESS_INPUT);
        } }
        jtemp8 = GameCommandsFactory_getInstance();
        jtemp7 = this.getCanvas();
        jtemp6 = jtemp7.getCustomCommandListener();
        ((void (*)(void *, void *, void *))JR_method(jtemp6, "commandAction_2_CommandDisplayable"))(jtemp6, jtemp8.START_COMMAND, (NullCanvas_jclinit(), NullCanvas_NULL_CANVAS));
        return size;
   }
};


void DemoCanvasBasicStartInputProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


