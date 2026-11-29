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
// package org.allbinary.direction
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "StringMaker"

public class Direction : JObject
{
public:
   JString name;
   JString otherName;
   int value;
   int frameFactor;
   Direction jinit_Direction_4(JString name, JString otherName, int value, int frameFactor)
   {
      jinit_JObject_0();
      {
        this.name = name;
        this.otherName = otherName;
        this.value = value;
        this.frameFactor = frameFactor;
        (Direction_jclinit(), Direction_directionArray)[value] = this;
      }
      return this;
   }
   virtual int getValue()
   {
        return this.value;
   }
   virtual int getFrameFactor()
   {
        return this.frameFactor;
   }
   virtual JString getOtherName()
   {
        return this.otherName;
   }
   virtual JString getName()
   {
        return this.name;
   }
   virtual JString toString()
   {
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(JR_lit("Direction: "));
        stringBuffer.append(this.getName());
        stringBuffer.append(JR_lit(" Or: "));
        stringBuffer.append(this.getOtherName());
        stringBuffer.append(JR_lit(" Value: "));
        stringBuffer.appendint(this.value);
        return stringBuffer.toString();
   }
};

Direction * Direction_directionArray;

void Direction_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   Direction_directionArray = ((Direction *) JR_newArray(sizeof(Direction), 13));
}

Direction Direction_getInstance1(int direction)
{
        return (Direction_jclinit(), Direction_directionArray)[direction];
}


