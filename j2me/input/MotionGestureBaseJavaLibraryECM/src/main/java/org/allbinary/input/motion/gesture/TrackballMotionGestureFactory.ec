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

public class TrackballMotionGestureFactory : JObject
{
public:
   MotionGestureInput LEFT;
   MotionGestureInput RIGHT;
   MotionGestureInput UP;
   MotionGestureInput DOWN;
   TrackballMotionGestureFactory jinit_TrackballMotionGestureFactory_0()
   {
      InputFactory jtemp3;
      jinit_JObject_0();
      {
        int MAX;
        jtemp3 = InputFactory_getInstance();
        MAX = jtemp3.MAX;
        this.LEFT = (MotionGestureInput { }).jinit_MotionGestureInput_2(MAX - 26, JR_lit("L Trackball"));
        this.RIGHT = (MotionGestureInput { }).jinit_MotionGestureInput_2(MAX - 27, JR_lit("R Trackball"));
        this.UP = (MotionGestureInput { }).jinit_MotionGestureInput_2(MAX - 28, JR_lit("Up Trackball"));
        this.DOWN = (MotionGestureInput { }).jinit_MotionGestureInput_2(MAX - 29, JR_lit("D Trackball"));
      }
      return this;
   }
};

JObject TrackballMotionGestureFactory_instance;

void TrackballMotionGestureFactory_jclinit()
{
   static bool jdone = false;
      NullUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = NullUtil_getInstance();
    
   TrackballMotionGestureFactory_instance = jtemp1.NULL_OBJECT;
}

TrackballMotionGestureFactory TrackballMotionGestureFactory_getInstance()
{
      NullUtil jtemp2;
        jtemp2 = NullUtil_getInstance();
        if ((TrackballMotionGestureFactory_jclinit(), TrackballMotionGestureFactory_instance) == jtemp2.NULL_OBJECT) {
            TrackballMotionGestureFactory_instance = (TrackballMotionGestureFactory { }).jinit_TrackballMotionGestureFactory_0();
        }
        return ((TrackballMotionGestureFactory)((TrackballMotionGestureFactory_jclinit(), TrackballMotionGestureFactory_instance)));
}


