/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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
// package org.allbinary.game.layer
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CommonSeps"
import "PositionStrings"
import "StringMaker"
import "StringUtil"
import "ABHashtable"

public class LayerUtil : JObject
{
public:

   LayerUtil jinit_LayerUtil_0()
   {
      jinit_JObject_0();
      return this;
   }
};

JString LayerUtil_HASHTABLE;

void LayerUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   LayerUtil_HASHTABLE = JR_lit("Hashtable: ");
}

JString LayerUtil_toString4(ABHashtable hashtable, int x, int y, int z)
{
      StringUtil jtemp1;
        CommonSeps commonSeps;
        PositionStrings positionStrings;
        StringMaker stringBuffer;
        commonSeps = CommonSeps_getInstance();
        positionStrings = PositionStrings_getInstance();
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append((LayerUtil_jclinit(), LayerUtil_HASHTABLE));
        jtemp1 = StringUtil_getInstance();
        stringBuffer.append(jtemp1.toString1(hashtable));
        stringBuffer.append(commonSeps.SPACE);
        stringBuffer.append(positionStrings.X_LABEL);
        stringBuffer.appendint(x);
        stringBuffer.append(commonSeps.SPACE);
        stringBuffer.append(positionStrings.Y_LABEL);
        stringBuffer.appendint(y);
        stringBuffer.append(commonSeps.SPACE);
        stringBuffer.append(positionStrings.Z_LABEL);
        stringBuffer.appendint(z);
        return stringBuffer.toString();
}


