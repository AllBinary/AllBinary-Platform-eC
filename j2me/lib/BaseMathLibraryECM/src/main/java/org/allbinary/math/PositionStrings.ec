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
// package org.allbinary.math
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class PositionStrings : JObject
{
public:
   JString X;
   JString Y;
   JString X_LABEL;
   JString Y_LABEL;
   JString Z_LABEL;
   JString DX_LABEL;
   JString DY_LABEL;
   JString DZ_LABEL;

   void jfields_PositionStrings()
   {
    this.X = JR_lit("x");
    this.Y = JR_lit("y");
    this.X_LABEL = JR_lit("x: ");
    this.Y_LABEL = JR_lit("y: ");
    this.Z_LABEL = JR_lit("z: ");
    this.DX_LABEL = JR_lit("dx: ");
    this.DY_LABEL = JR_lit("dy: ");
    this.DZ_LABEL = JR_lit("dz: ");
   }

   PositionStrings jinit_PositionStrings_0()
   {
      jinit_JObject_0();
      jfields_PositionStrings();
      return this;
   }
};

PositionStrings PositionStrings_instance;

void PositionStrings_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   PositionStrings_instance = (PositionStrings { }).jinit_PositionStrings_0();
}

PositionStrings PositionStrings_getInstance()
{
        return (PositionStrings_jclinit(), PositionStrings_instance);
}


