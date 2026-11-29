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
// package org.allbinary.input.motion.button
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "NullUtil"
import "LogUtil"
import "TouchButtonInput"
import "InputFactory"
import "BasicArrayListD"
import "BasicArrayList"
import "InputToGameKeyMapping"
import "StringMaker"
import "CommonLabels"

public class BasicTouchInputFactory : JObject
{
public:
   LogUtil logUtil;
   TouchButtonInput SPECIAL_BUTTON_SIX;
   TouchButtonInput SPECIAL_BUTTON_FIVE;
   TouchButtonInput SPECIAL_BUTTON_FOUR;
   TouchButtonInput SPECIAL_BUTTON_THREE;
   TouchButtonInput SPECIAL_BUTTON_TWO;
   TouchButtonInput SPECIAL_BUTTON_ONE;
   TouchButtonInput UP;
   TouchButtonInput LEFT;
   TouchButtonInput RIGHT;
   TouchButtonInput DOWN;
   TouchButtonInput NONE;
   bool initialized;
   BasicArrayList list;

   void jfields_BasicTouchInputFactory()
   {
      InputFactory jtemp3;
      InputFactory jtemp4;
      InputFactory jtemp5;
      InputFactory jtemp6;
      InputFactory jtemp7;
      InputFactory jtemp8;
      InputFactory jtemp9;
      InputFactory jtemp10;
      InputFactory jtemp11;
      InputFactory jtemp12;
      InputFactory jtemp13;
    this.logUtil = LogUtil_getInstance();
    jtemp3 = InputFactory_getInstance();
    this.SPECIAL_BUTTON_SIX = (TouchButtonInput { }).jinit_TouchButtonInput_2(jtemp3.MAX - 30, JR_lit("Button 6"));
    jtemp4 = InputFactory_getInstance();
    this.SPECIAL_BUTTON_FIVE = (TouchButtonInput { }).jinit_TouchButtonInput_2(jtemp4.MAX - 31, JR_lit("Button 5"));
    jtemp5 = InputFactory_getInstance();
    this.SPECIAL_BUTTON_FOUR = (TouchButtonInput { }).jinit_TouchButtonInput_2(jtemp5.MAX - 32, JR_lit("Button 4"));
    jtemp6 = InputFactory_getInstance();
    this.SPECIAL_BUTTON_THREE = (TouchButtonInput { }).jinit_TouchButtonInput_2(jtemp6.MAX - 33, JR_lit("Button 3"));
    jtemp7 = InputFactory_getInstance();
    this.SPECIAL_BUTTON_TWO = (TouchButtonInput { }).jinit_TouchButtonInput_2(jtemp7.MAX - 34, JR_lit("Button 2"));
    jtemp8 = InputFactory_getInstance();
    this.SPECIAL_BUTTON_ONE = (TouchButtonInput { }).jinit_TouchButtonInput_2(jtemp8.MAX - 35, JR_lit("Button 1"));
    jtemp9 = InputFactory_getInstance();
    this.UP = (TouchButtonInput { }).jinit_TouchButtonInput_2(jtemp9.MAX - 36, JR_lit("Up Button"));
    jtemp10 = InputFactory_getInstance();
    this.LEFT = (TouchButtonInput { }).jinit_TouchButtonInput_2(jtemp10.MAX - 37, JR_lit("Left Button"));
    jtemp11 = InputFactory_getInstance();
    this.RIGHT = (TouchButtonInput { }).jinit_TouchButtonInput_2(jtemp11.MAX - 38, JR_lit("Right Button"));
    jtemp12 = InputFactory_getInstance();
    this.DOWN = (TouchButtonInput { }).jinit_TouchButtonInput_2(jtemp12.MAX - 39, JR_lit("Down Button"));
    jtemp13 = InputFactory_getInstance();
    this.NONE = (TouchButtonInput { }).jinit_TouchButtonInput_2(jtemp13.MAX - 40, JR_lit("No Button"));
    this.initialized = false;
    this.list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
   }

   BasicTouchInputFactory jinit_BasicTouchInputFactory_0()
   {
      jinit_JObject_0();
      jfields_BasicTouchInputFactory();
      return this;
   }
   virtual void init(InputToGameKeyMapping inputToGameKeyMapping)
   {
        if (!this.initialized) {
            this.initialized = true;
            this.list.add(this.UP);
            this.list.add(this.LEFT);
            this.list.add(this.RIGHT);
            this.list.add(this.DOWN);
            this.list.add(this.SPECIAL_BUTTON_TWO);
            this.list.add(this.SPECIAL_BUTTON_FOUR);
            this.list.add(this.SPECIAL_BUTTON_THREE);
            this.list.add(this.SPECIAL_BUTTON_ONE);
            this.list.add(this.SPECIAL_BUTTON_FIVE);
            this.list.add(this.SPECIAL_BUTTON_SIX);
            this.updateAllList(this.list, inputToGameKeyMapping);
        }
   }
   virtual void updateAll(InputToGameKeyMapping inputToGameKeyMapping)
   {
        this.updateAllList(this.getList(), inputToGameKeyMapping);
   }
   virtual void updateAllList(BasicArrayList list, InputToGameKeyMapping inputToGameKeyMapping)
   {
      StringMaker jtemp14;
      StringMaker jtemp15;
      StringMaker jtemp16;
      CommonLabels jtemp17;
        jtemp17 = CommonLabels_getInstance();
        jtemp16 = (StringMaker { }).jinit_StringMaker_0();
        jtemp15 = jtemp16.append(jtemp17.START);
        jtemp14 = jtemp15.appendint(list.size());
        this.logUtil.putF(jtemp14.toString(), this, JR_lit("updateAll"));
        { int index; for (index = list.size() - 1; index >= 0; index--) {
            TouchButtonInput touchButtonInput;
            touchButtonInput = ((TouchButtonInput)(list.get_(index)));
            touchButtonInput.update(inputToGameKeyMapping);
        } }
   }
   virtual BasicArrayList getList()
   {
        return this.list;
   }
};

JObject BasicTouchInputFactory_instance;

void BasicTouchInputFactory_jclinit()
{
   static bool jdone = false;
      NullUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = NullUtil_getInstance();
    
   BasicTouchInputFactory_instance = jtemp1.NULL_OBJECT;
}

BasicTouchInputFactory BasicTouchInputFactory_getInstance()
{
      NullUtil jtemp2;
        jtemp2 = NullUtil_getInstance();
        if ((BasicTouchInputFactory_jclinit(), BasicTouchInputFactory_instance) == jtemp2.NULL_OBJECT) {
            BasicTouchInputFactory_instance = (BasicTouchInputFactory { }).jinit_BasicTouchInputFactory_0();
        }
        return ((BasicTouchInputFactory)((BasicTouchInputFactory_jclinit(), BasicTouchInputFactory_instance)));
}


