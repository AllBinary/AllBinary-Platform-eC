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
// package org.allbinary.string
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class CommonPhoneStrings : JObject
{
public:
   JString UP;
   JString DOWN;
   JString LEFT;
   JString RIGHT;
   JString ZERO;
   JString ONE;
   JString TWO;
   JString THREE;
   JString FOUR;
   JString FIVE;
   JString SIX;
   JString SEVEN;
   JString EIGHT;
   JString NINE;
   JString POUND;
   JString STAR;
   JString FIRE;

   void jfields_CommonPhoneStrings()
   {
    this.UP = JR_lit("UP");
    this.DOWN = JR_lit("DOWN");
    this.LEFT = JR_lit("LEFT");
    this.RIGHT = JR_lit("RIGHT");
    this.ZERO = JR_lit("0");
    this.ONE = JR_lit("1");
    this.TWO = JR_lit("2");
    this.THREE = JR_lit("3");
    this.FOUR = JR_lit("4");
    this.FIVE = JR_lit("5");
    this.SIX = JR_lit("6");
    this.SEVEN = JR_lit("7");
    this.EIGHT = JR_lit("8");
    this.NINE = JR_lit("9");
    this.POUND = JR_lit("#");
    this.STAR = JR_lit("*");
    this.FIRE = JR_lit("FIRE");
   }

   CommonPhoneStrings jinit_CommonPhoneStrings_0()
   {
      jinit_JObject_0();
      jfields_CommonPhoneStrings();
      return this;
   }
};

CommonPhoneStrings CommonPhoneStrings_instance;

void CommonPhoneStrings_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   CommonPhoneStrings_instance = (CommonPhoneStrings { }).jinit_CommonPhoneStrings_0();
}

CommonPhoneStrings CommonPhoneStrings_getInstance()
{
        return (CommonPhoneStrings_jclinit(), CommonPhoneStrings_instance);
}


