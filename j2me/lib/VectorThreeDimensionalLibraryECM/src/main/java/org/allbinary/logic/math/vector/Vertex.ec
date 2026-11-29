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
// package org.allbinary.logic.math.vector
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicDecimal"
import "StringMaker"
import "PositionStrings"
import "CommonSeps"

public class Vertex : JObject
{
public:
   BasicDecimal x;
   BasicDecimal y;
   BasicDecimal z;

   void jfields_Vertex()
   {
    this.x = (BasicDecimal { }).jinit_BasicDecimal_1(0);
    this.y = (BasicDecimal { }).jinit_BasicDecimal_1(0);
    this.z = (BasicDecimal { }).jinit_BasicDecimal_1(0);
   }
   Vertex jinit_Vertex_0()
   {
      jinit_JObject_0();
      jfields_Vertex();
      {
      }
      return this;
   }
   virtual JString toString()
   {
      CommonSeps jtemp1;
      CommonSeps jtemp2;
        StringMaker stringBuffer;
        PositionStrings positionStrings;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        positionStrings = PositionStrings_getInstance();
        stringBuffer.append(positionStrings.X_LABEL);
        stringBuffer.append(this.x.toString());
        jtemp1 = CommonSeps_getInstance();
        stringBuffer.append(jtemp1.SPACE);
        stringBuffer.append(positionStrings.Y_LABEL);
        stringBuffer.append(this.y.toString());
        jtemp2 = CommonSeps_getInstance();
        stringBuffer.append(jtemp2.SPACE);
        stringBuffer.append(positionStrings.Z_LABEL);
        stringBuffer.append(this.z.toString());
        return stringBuffer.toString();
   }
};


void Vertex_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


