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
import "Direction"
import "CommonPhoneStrings"
import "StringMaker"
import "CommonSeps"

public class DirectionFactory : JObject
{
public:
   JString NAME;
   Direction LEFT;
   Direction RIGHT;
   Direction DOWN;
   Direction UP;
   Direction UP_LEFT;
   Direction UP_RIGHT;
   Direction DOWN_LEFT;
   Direction DOWN_RIGHT;
   Direction NOT_BORDERED_WITH;
   Direction NO_DIRECTION;
   Direction TOP;
   Direction BOTTOM;
   Direction ALL_DIRECTION;

   void jfields_DirectionFactory()
   {
      CommonPhoneStrings jtemp1;
      CommonPhoneStrings jtemp2;
      CommonPhoneStrings jtemp3;
      CommonPhoneStrings jtemp4;
    this.NAME = JR_lit("DIRECTION");
    jtemp1 = CommonPhoneStrings_getInstance();
    this.LEFT = (Direction { }).jinit_Direction_4(jtemp1.LEFT, JR_lit("WEST"), 0, 1);
    jtemp2 = CommonPhoneStrings_getInstance();
    this.RIGHT = (Direction { }).jinit_Direction_4(jtemp2.RIGHT, JR_lit("EAST"), 1, 0);
    jtemp3 = CommonPhoneStrings_getInstance();
    this.DOWN = (Direction { }).jinit_Direction_4(jtemp3.DOWN, JR_lit("SOUTH"), 2, 0);
    jtemp4 = CommonPhoneStrings_getInstance();
    this.UP = (Direction { }).jinit_Direction_4(jtemp4.UP, JR_lit("NORTH"), 3, 0);
    this.NOT_BORDERED_WITH = (Direction { }).jinit_Direction_4(JR_lit("NOT_BORDERED_WITH"), JR_lit("NOT_BORDERED_WITH"), 8, 0);
    this.NO_DIRECTION = (Direction { }).jinit_Direction_4(JR_lit("NO_DIRECTION"), JR_lit("NO_DIRECTION"), 9, 0);
    this.TOP = (Direction { }).jinit_Direction_4(JR_lit("TOP"), JR_lit("TOP"), 10, 0);
    this.BOTTOM = (Direction { }).jinit_Direction_4(JR_lit("BOTTOM"), JR_lit("BOTTOM"), 11, 0);
    this.ALL_DIRECTION = (Direction { }).jinit_Direction_4(JR_lit("ALL_DIRECTION"), JR_lit("ALL_DIRECTION"), 12, 0);
   }
   DirectionFactory jinit_DirectionFactory_0()
   {
      StringMaker jtemp5;
      StringMaker jtemp6;
      StringMaker jtemp7;
      StringMaker jtemp8;
      StringMaker jtemp9;
      StringMaker jtemp10;
      StringMaker jtemp11;
      StringMaker jtemp12;
      StringMaker jtemp13;
      StringMaker jtemp14;
      StringMaker jtemp15;
      StringMaker jtemp16;
      jinit_JObject_0();
      jfields_DirectionFactory();
      {
        StringMaker stringBuffer;
        CommonSeps commonSeps;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        commonSeps = CommonSeps_getInstance();
        jtemp7 = stringBuffer.append(this.UP.getOtherName());
        jtemp6 = jtemp7.append(commonSeps.SPACE);
        jtemp5 = jtemp6.append(this.LEFT.getOtherName());
        this.UP_LEFT = (Direction { }).jinit_Direction_4(JR_lit("UP LEFT"), jtemp5.toString(), 4, 0);
        stringBuffer.delete_(0, stringBuffer.length());
        jtemp10 = stringBuffer.append(this.UP.getOtherName());
        jtemp9 = jtemp10.append(commonSeps.SPACE);
        jtemp8 = jtemp9.append(this.RIGHT.getOtherName());
        this.UP_RIGHT = (Direction { }).jinit_Direction_4(JR_lit("UP RIGHT"), jtemp8.toString(), 5, 0);
        stringBuffer.delete_(0, stringBuffer.length());
        jtemp13 = stringBuffer.append(this.DOWN.getOtherName());
        jtemp12 = jtemp13.append(commonSeps.SPACE);
        jtemp11 = jtemp12.append(this.LEFT.getOtherName());
        this.DOWN_LEFT = (Direction { }).jinit_Direction_4(JR_lit("DOWN LEFT"), jtemp11.toString(), 6, 0);
        stringBuffer.delete_(0, stringBuffer.length());
        jtemp16 = stringBuffer.append(this.DOWN.getOtherName());
        jtemp15 = jtemp16.append(commonSeps.SPACE);
        jtemp14 = jtemp15.append(this.RIGHT.getOtherName());
        this.DOWN_RIGHT = (Direction { }).jinit_Direction_4(JR_lit("DOWN RIGHT"), jtemp14.toString(), 7, 0);
      }
      return this;
   }
};

DirectionFactory DirectionFactory_instance;

void DirectionFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   DirectionFactory_instance = (DirectionFactory { }).jinit_DirectionFactory_0();
}

DirectionFactory DirectionFactory_getInstance()
{
        return (DirectionFactory_jclinit(), DirectionFactory_instance);
}


