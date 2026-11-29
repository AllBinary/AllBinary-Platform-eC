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
import "BasicArrayListUtil"
import "NullCanvas"
import "GameKeyEvent"
import "MotionGestureEvent"

public class NoMenuInputProcessor : BasicMenuInputProcessor
{
public:
   NoMenuInputProcessor jinit_NoMenuInputProcessor_0()
   {
      BasicArrayListUtil jtemp1;
      {
        jtemp1 = BasicArrayListUtil_getInstance();
        jinit_BasicMenuInputProcessor_3(jtemp1.getImmutableInstance(), -1, (NullCanvas_jclinit(), NullCanvas_NULL_CANVAS));
      }
      return this;
   }
   virtual void onDownGameKeyEvent(GameKeyEvent gameKeyEvent)
   {
   }
   virtual void onUpGameKeyEvent(GameKeyEvent gameKeyEvent)
   {
   }
   virtual void onMotionGestureEvent(MotionGestureEvent motionGestureEvent)
   {
   }
};

NoMenuInputProcessor NoMenuInputProcessor_SINGLETON;

void NoMenuInputProcessor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   NoMenuInputProcessor_SINGLETON = (NoMenuInputProcessor { }).jinit_NoMenuInputProcessor_0();
}

NoMenuInputProcessor NoMenuInputProcessor_getInstance()
{
        return (NoMenuInputProcessor_jclinit(), NoMenuInputProcessor_SINGLETON);
}


