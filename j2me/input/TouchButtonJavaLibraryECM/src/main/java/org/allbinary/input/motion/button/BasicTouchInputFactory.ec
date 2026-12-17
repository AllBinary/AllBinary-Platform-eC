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
import "BasicArrayListD"
import "BasicArrayList"
import "InputFactory"
import "InputToGameKeyMapping"
import "StringMaker"
import "CommonLabels"

public class BasicTouchInputFactory : JObject
{
public:
   LogUtil logUtil;
   TouchButtonInput SPECIAL_BUTTON_SEVEN_TESTING_ONLY;
   TouchButtonInput SPECIAL_BUTTON_EIGHT_TESTING_ONLY;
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
    this.logUtil = LogUtil_getInstance();
    this.initialized = false;
    this.list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
   }
   BasicTouchInputFactory jinit_BasicTouchInputFactory_0()
   {
      InputFactory jtemp3;
      jinit_JObject_0();
      jfields_BasicTouchInputFactory();
      {
        int MAX;
        jtemp3 = InputFactory_getInstance();
        MAX = jtemp3.MAX;
        this.SPECIAL_BUTTON_SEVEN_TESTING_ONLY = (TouchButtonInput { }).jinit_TouchButtonInput_2(MAX - 41, JR_lit("Button 7 - Testing Only May Cross Over Key Values"));
        this.SPECIAL_BUTTON_EIGHT_TESTING_ONLY = (TouchButtonInput { }).jinit_TouchButtonInput_2(MAX - 42, JR_lit("Button 8 - Testing Only May Cross Over Key Values"));
        this.SPECIAL_BUTTON_SIX = (TouchButtonInput { }).jinit_TouchButtonInput_2(MAX - 30, JR_lit("Button 6"));
        this.SPECIAL_BUTTON_FIVE = (TouchButtonInput { }).jinit_TouchButtonInput_2(MAX - 31, JR_lit("Button 5"));
        this.SPECIAL_BUTTON_FOUR = (TouchButtonInput { }).jinit_TouchButtonInput_2(MAX - 32, JR_lit("Button 4"));
        this.SPECIAL_BUTTON_THREE = (TouchButtonInput { }).jinit_TouchButtonInput_2(MAX - 33, JR_lit("Button 3"));
        this.SPECIAL_BUTTON_TWO = (TouchButtonInput { }).jinit_TouchButtonInput_2(MAX - 34, JR_lit("Button 2"));
        this.SPECIAL_BUTTON_ONE = (TouchButtonInput { }).jinit_TouchButtonInput_2(MAX - 35, JR_lit("Button 1"));
        this.UP = (TouchButtonInput { }).jinit_TouchButtonInput_2(MAX - 36, JR_lit("Up Button"));
        this.LEFT = (TouchButtonInput { }).jinit_TouchButtonInput_2(MAX - 37, JR_lit("Left Button"));
        this.RIGHT = (TouchButtonInput { }).jinit_TouchButtonInput_2(MAX - 38, JR_lit("Right Button"));
        this.DOWN = (TouchButtonInput { }).jinit_TouchButtonInput_2(MAX - 39, JR_lit("Down Button"));
        this.NONE = (TouchButtonInput { }).jinit_TouchButtonInput_2(MAX - 40, JR_lit("No Button"));
      }
      return this;
   }
   virtual void init(InputToGameKeyMapping inputToGameKeyMapping)
   {
        if (!this.initialized) {
            this.initialized = 1;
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
            this.list.add(this.SPECIAL_BUTTON_SIX);
            this.list.add(this.SPECIAL_BUTTON_SEVEN_TESTING_ONLY);
            this.list.add(this.SPECIAL_BUTTON_EIGHT_TESTING_ONLY);
            this.updateAllFromList(this.list, inputToGameKeyMapping);
        }
   }
   virtual void updateAll(InputToGameKeyMapping inputToGameKeyMapping)
   {
        this.updateAllFromList(this.list, inputToGameKeyMapping);
   }
   virtual void updateAllFromList(BasicArrayList list, InputToGameKeyMapping inputToGameKeyMapping)
   {
      StringMaker jtemp4;
      StringMaker jtemp5;
      StringMaker jtemp6;
      CommonLabels jtemp7;
        TouchButtonInput touchButtonInput;
        jtemp7 = CommonLabels_getInstance();
        jtemp6 = (StringMaker { }).jinit_StringMaker_0();
        jtemp5 = jtemp6.append(jtemp7.START_LABEL);
        jtemp4 = jtemp5.appendint(list.size());
        this.logUtil.putF(jtemp4.toString(), this, JR_lit("updateAll"));
        touchButtonInput = null;
        { int index; for (index = list.size() - 1; index >= 0; index--) {
            touchButtonInput = ((TouchButtonInput)(list.objectArray[JR_index((void *)(list.objectArray), index)]));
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


