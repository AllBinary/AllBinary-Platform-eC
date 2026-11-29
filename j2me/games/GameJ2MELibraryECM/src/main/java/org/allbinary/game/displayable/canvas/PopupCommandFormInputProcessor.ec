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
import "CommandFormInputProcessor"
import "BasicArrayList"
import "MyCanvas"
import "ScrollSelectionForm"
import "PopupMenuInputProcessor"
import "MotionGestureEvent"

public class PopupCommandFormInputProcessor : CommandFormInputProcessor
{
public:
   PopupCommandFormInputProcessor jinit_PopupCommandFormInputProcessor_5(BasicArrayList gameKeyEventList, int playerInputId, MyCanvas gameCanvas, ScrollSelectionForm form, PopupMenuInputProcessor popupMenuInputProcessor)
   {
      {
        jinit_CommandFormInputProcessor_4(gameKeyEventList, playerInputId, gameCanvas, form);
      }
      return this;
   }
   virtual int processInput(int key)
   {
        return CommandFormInputProcessor::processInput(key);
   }
   virtual void processMotionInput(MotionGestureEvent motionGestureEvent)
   {
        CommandFormInputProcessor::processMotionInput(motionGestureEvent);
   }
};


void PopupCommandFormInputProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


