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
// package org.allbinary.input.gyro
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

public class OrientationMotionGestureFactory : JObject
{
public:
   MotionGestureInput LEFT;
   MotionGestureInput RIGHT;
   MotionGestureInput UP;
   MotionGestureInput DOWN;
   MotionGestureInput ROLL_LEFT;
   MotionGestureInput ROLL_RIGHT;
   OrientationMotionGestureFactory jinit_OrientationMotionGestureFactory_0()
   {
      InputFactory jtemp3;
      jinit_JObject_0();
      {
        int MAX;
        jtemp3 = InputFactory_getInstance();
        MAX = jtemp3.MAX;
        this.LEFT = (MotionGestureInput { }).jinit_MotionGestureInput_2(MAX - 20, JR_lit("Left Orient"));
        this.RIGHT = (MotionGestureInput { }).jinit_MotionGestureInput_2(MAX - 21, JR_lit("Right Orient"));
        this.UP = (MotionGestureInput { }).jinit_MotionGestureInput_2(MAX - 22, JR_lit("Up Orient"));
        this.DOWN = (MotionGestureInput { }).jinit_MotionGestureInput_2(MAX - 23, JR_lit("Down Orient"));
        this.ROLL_LEFT = (MotionGestureInput { }).jinit_MotionGestureInput_2(MAX - 24, JR_lit("Roll Left"));
        this.ROLL_RIGHT = (MotionGestureInput { }).jinit_MotionGestureInput_2(MAX - 25, JR_lit("Roll Right"));
      }
      return this;
   }
};

JObject OrientationMotionGestureFactory_instance;

void OrientationMotionGestureFactory_jclinit()
{
   static bool jdone = false;
      NullUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = NullUtil_getInstance();
    
   OrientationMotionGestureFactory_instance = jtemp1.NULL_OBJECT;
}

OrientationMotionGestureFactory OrientationMotionGestureFactory_getInstance()
{
      NullUtil jtemp2;
        jtemp2 = NullUtil_getInstance();
        if ((OrientationMotionGestureFactory_jclinit(), OrientationMotionGestureFactory_instance) == jtemp2.NULL_OBJECT) {
            OrientationMotionGestureFactory_instance = (OrientationMotionGestureFactory { }).jinit_OrientationMotionGestureFactory_0();
        }
        return ((OrientationMotionGestureFactory)((OrientationMotionGestureFactory_jclinit(), OrientationMotionGestureFactory_instance)));
}


