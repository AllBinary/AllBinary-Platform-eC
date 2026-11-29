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
import "CommonPhoneStrings"
import "Canvas"

public class CanvasUtil : JObject
{
public:
   CanvasUtil jinit_CanvasUtil_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};


void CanvasUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

JString CanvasUtil_getKeyName(int key)
{
        CommonPhoneStrings commonPhoneStrings;
        commonPhoneStrings = CommonPhoneStrings_getInstance();
        if (key == (Canvas_jclinit(), Canvas_UP)) {
            return commonPhoneStrings.UP;
        } else if (key == (Canvas_jclinit(), Canvas_DOWN)) {
            return commonPhoneStrings.DOWN;
        } else if (key == (Canvas_jclinit(), Canvas_RIGHT)) {
            return commonPhoneStrings.RIGHT;
        } else if (key == (Canvas_jclinit(), Canvas_LEFT)) {
            return commonPhoneStrings.LEFT;
        } else if (key == (Canvas_jclinit(), Canvas_FIRE)) {
            return commonPhoneStrings.FIRE;
        }
        return JR_lit("UNKNOWN KEY");
}


