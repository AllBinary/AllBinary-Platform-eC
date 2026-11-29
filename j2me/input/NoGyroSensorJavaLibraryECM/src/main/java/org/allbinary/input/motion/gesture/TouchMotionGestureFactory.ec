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
// package org.allbinary.input.motion.gesture
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "NullUtil"
import "MotionGestureInput"
import "InputFactory"

public class TouchMotionGestureFactory : JObject
{
public:
   MotionGestureInput LEFT;
   MotionGestureInput RIGHT;
   MotionGestureInput UP;
   MotionGestureInput DOWN;
   MotionGestureInput PRESSED;
   MotionGestureInput RELEASED;
   MotionGestureInput DIAGONAL_DOWN_RIGHT;
   MotionGestureInput DIAGONAL_DOWN_LEFT;
   MotionGestureInput DIAGONAL_UP_RIGHT;
   MotionGestureInput DIAGONAL_UP_LEFT;
   MotionGestureInput SCROLL_UP;
   MotionGestureInput SCROLL_DOWN;
   MotionGestureInput NO_MOTION;
   MotionGestureInput LAST_MOTION;
   TouchMotionGestureFactory jinit_TouchMotionGestureFactory_0()
   {
      InputFactory jtemp3;
      jinit_JObject_0();
      {
        int MAX;
        jtemp3 = InputFactory_getInstance();
        MAX = jtemp3.MAX;
        this.LEFT = (MotionGestureInput { }).jinit_MotionGestureInput_2(MAX - 3, JR_lit("Left Touch"));
        this.RIGHT = (MotionGestureInput { }).jinit_MotionGestureInput_2(MAX - 4, JR_lit("Right Touch"));
        this.UP = (MotionGestureInput { }).jinit_MotionGestureInput_2(MAX - 5, JR_lit("Up Touch"));
        this.DOWN = (MotionGestureInput { }).jinit_MotionGestureInput_2(MAX - 6, JR_lit("Down Touch"));
        this.PRESSED = (MotionGestureInput { }).jinit_MotionGestureInput_2(MAX - 7, JR_lit("Screen Press"));
        this.RELEASED = (MotionGestureInput { }).jinit_MotionGestureInput_2(MAX - 8, JR_lit("Released"));
        this.DIAGONAL_DOWN_RIGHT = (MotionGestureInput { }).jinit_MotionGestureInput_2(MAX - 9, JR_lit("Diagonal Dn R"));
        this.DIAGONAL_DOWN_LEFT = (MotionGestureInput { }).jinit_MotionGestureInput_2(MAX - 10, JR_lit("Diagonal Dn L"));
        this.DIAGONAL_UP_RIGHT = (MotionGestureInput { }).jinit_MotionGestureInput_2(MAX - 11, JR_lit("Diagonal Up R"));
        this.DIAGONAL_UP_LEFT = (MotionGestureInput { }).jinit_MotionGestureInput_2(MAX - 12, JR_lit("Diagonal Up L"));
        this.SCROLL_UP = (MotionGestureInput { }).jinit_MotionGestureInput_2(MAX - 13, JR_lit("Scroll Up"));
        this.SCROLL_DOWN = (MotionGestureInput { }).jinit_MotionGestureInput_2(MAX - 14, JR_lit("Scroll Down"));
        this.NO_MOTION = (MotionGestureInput { }).jinit_MotionGestureInput_2(MAX - 2, JR_lit("No Motion"));
        this.LAST_MOTION = (MotionGestureInput { }).jinit_MotionGestureInput_2(MAX - 19, JR_lit("Last Motion"));
      }
      return this;
   }
};

JObject TouchMotionGestureFactory_instance;

void TouchMotionGestureFactory_jclinit()
{
   static bool jdone = false;
      NullUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = NullUtil_getInstance();
    
   TouchMotionGestureFactory_instance = jtemp1.NULL_OBJECT;
}

TouchMotionGestureFactory TouchMotionGestureFactory_getInstance()
{
      NullUtil jtemp2;
        jtemp2 = NullUtil_getInstance();
        if ((TouchMotionGestureFactory_jclinit(), TouchMotionGestureFactory_instance) == jtemp2.NULL_OBJECT) {
            TouchMotionGestureFactory_instance = (TouchMotionGestureFactory { }).jinit_TouchMotionGestureFactory_0();
        }
        return ((TouchMotionGestureFactory)((TouchMotionGestureFactory_jclinit(), TouchMotionGestureFactory_instance)));
}


