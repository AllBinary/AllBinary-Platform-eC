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
import "PlayerGameInput"
import "BaseMotionGestureEventListener"
import "BasicArrayListD"
import "BasicArrayList"
import "NullCanvas"
import "Canvas"
import "MotionGestureEvent"
import "MyCanvas"

public class BasicMenuInputProcessor : PlayerGameInput
{
public:
   BasicArrayList motionGestureEventList;
   Canvas canvas;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "BaseMotionGestureEventListener") || !strcmp(jname, "EventListenerInterface") || PlayerGameInput::jimplements(jname);
   }

   void jfields_BasicMenuInputProcessor()
   {
    this.motionGestureEventList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
    this.canvas = (NullCanvas_jclinit(), NullCanvas_NULL_CANVAS);
   }
   BasicMenuInputProcessor jinit_BasicMenuInputProcessor_3(BasicArrayList gameKeyEventList, int playerInputId, Canvas gameCanvas)
   {
      {
        jinit_PlayerGameInput_3(gameKeyEventList, (BasicArrayListD { }).jinit_BasicArrayListD_0(), playerInputId);
        jfields_BasicMenuInputProcessor();
        this.canvas = gameCanvas;
      }
      return this;
   }
   virtual void onMotionGestureEvent(MotionGestureEvent motionGestureEvent)
   {
        this.motionGestureEventList.add(motionGestureEvent);
   }
   virtual void onScrolledMotionGestureEvent(MotionGestureEvent motionGestureEvent)
   {
   }
   void setCanvas(MyCanvas canvas)
   {
        this.canvas = canvas;
   }
   virtual MyCanvas getCanvas()
   {
        return ((MyCanvas)(this.canvas));
   }
   virtual int processInputList()
   {
        return -1;
   }
};


void BasicMenuInputProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


