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
import "CurrentlyPressedTouchButtonSingleton"
import "StringUtil"
import "StringMaker"
import "CommonSeps"
import "TouchButtonInput"
import "GPoint"

public class CurrentlyPressedTouchButtonSingletonDebug : CurrentlyPressedTouchButtonSingleton
{
public:
   JString string;
   JString listString;
   JString appendText;
   JString PRESSED_AND_FIRED;
   JString PRESSED_AND_NOT_FIRED;
   JString ASSOCIATED_RELEASED_AND_FIRED;
   JString RELEASED_AND_FIRED;
   JString RELEASED_AND_FIRED_2;
   JString RELEASED_AND_NOT_FIRED;

   void jfields_CurrentlyPressedTouchButtonSingletonDebug()
   {
      StringUtil jtemp1;
      StringUtil jtemp2;
      StringUtil jtemp3;
    jtemp1 = StringUtil_getInstance();
    this.string = jtemp1.EMPTY_STRING;
    jtemp2 = StringUtil_getInstance();
    this.listString = jtemp2.EMPTY_STRING;
    jtemp3 = StringUtil_getInstance();
    this.appendText = jtemp3.EMPTY_STRING;
    this.PRESSED_AND_FIRED = JR_lit("pressed & fired");
    this.PRESSED_AND_NOT_FIRED = JR_lit("pressed in button but not fired");
    this.ASSOCIATED_RELEASED_AND_FIRED = JR_lit("assoc. rel & fired");
    this.RELEASED_AND_FIRED = JR_lit("rel & fired 1");
    this.RELEASED_AND_FIRED_2 = JR_lit("rel & fired 2");
    this.RELEASED_AND_NOT_FIRED = JR_lit("rel & not fired");
   }

   CurrentlyPressedTouchButtonSingletonDebug jinit_CurrentlyPressedTouchButtonSingletonDebug_0()
   {
      jinit_CurrentlyPressedTouchButtonSingleton_0();
      jfields_CurrentlyPressedTouchButtonSingletonDebug();
      return this;
   }
   void appendTouchButtonInput(JString append, TouchButtonInput touchButtonInput)
   {
      CommonSeps jtemp4;
      StringMaker jtemp5;
      StringMaker jtemp6;
      StringMaker jtemp7;
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(touchButtonInput.toString());
        jtemp4 = CommonSeps_getInstance();
        stringBuffer.append(jtemp4.SPACE);
        stringBuffer.append(append);
        this.appendText = stringBuffer.toString();
        jtemp7 = (StringMaker { }).jinit_StringMaker_0();
        jtemp6 = jtemp7.append(this.listString);
        jtemp5 = jtemp6.append(this.appendText);
        this.string = jtemp5.toString();
   }
   void append(JString append)
   {
      StringMaker jtemp8;
      StringMaker jtemp9;
      StringMaker jtemp10;
      StringMaker jtemp11;
      StringMaker jtemp12;
      StringMaker jtemp13;
        jtemp10 = (StringMaker { }).jinit_StringMaker_0();
        jtemp9 = jtemp10.append(this.appendText);
        jtemp8 = jtemp9.append(append);
        this.appendText = jtemp8.toString();
        jtemp13 = (StringMaker { }).jinit_StringMaker_0();
        jtemp12 = jtemp13.append(this.listString);
        jtemp11 = jtemp12.append(this.appendText);
        this.string = jtemp11.toString();
   }
   virtual void clearLog(int x, int y)
   {
      StringMaker jtemp14;
      StringMaker jtemp15;
      StringMaker jtemp16;
      CommonSeps jtemp17;
      StringMaker jtemp18;
      StringMaker jtemp19;
      StringMaker jtemp20;
        jtemp17 = CommonSeps_getInstance();
        jtemp16 = (StringMaker { }).jinit_StringMaker_0();
        jtemp15 = jtemp16.append(GPoint_toStringStatic(x, y, 0));
        jtemp14 = jtemp15.append(jtemp17.SPACE);
        this.appendText = jtemp14.toString();
        jtemp20 = (StringMaker { }).jinit_StringMaker_0();
        jtemp19 = jtemp20.append(this.listString);
        jtemp18 = jtemp19.append(this.appendText);
        this.string = jtemp18.toString();
   }
   virtual void releaseAndNotFired()
   {
        this.append(this.RELEASED_AND_NOT_FIRED);
   }
   virtual void releaseAndFired(TouchButtonInput touchButtonInput)
   {
        this.appendTouchButtonInput(this.RELEASED_AND_FIRED, touchButtonInput);
   }
   virtual void releaseAndFired2(TouchButtonInput touchButtonInput)
   {
        this.appendTouchButtonInput(this.RELEASED_AND_FIRED_2, touchButtonInput);
   }
   virtual void releaseAndFiredAssociated(TouchButtonInput touchButtonInput)
   {
        this.appendTouchButtonInput(this.ASSOCIATED_RELEASED_AND_FIRED, touchButtonInput);
   }
   virtual void pressedAndFired(TouchButtonInput touchButtonInput)
   {
        this.appendTouchButtonInput(this.PRESSED_AND_FIRED, touchButtonInput);
   }
   virtual void pressedAndNotFired(TouchButtonInput touchButtonInput)
   {
        this.appendTouchButtonInput(this.PRESSED_AND_NOT_FIRED, touchButtonInput);
   }
   virtual TouchButtonInput removeAt(int index)
   {
      StringMaker jtemp21;
      StringMaker jtemp22;
      StringMaker jtemp23;
        TouchButtonInput touchButtonInput;
        touchButtonInput = CurrentlyPressedTouchButtonSingleton::removeAt(index);
        this.listString = this.list.toString();
        jtemp23 = (StringMaker { }).jinit_StringMaker_0();
        jtemp22 = jtemp23.append(this.listString);
        jtemp21 = jtemp22.append(this.appendText);
        this.string = jtemp21.toString();
        return touchButtonInput;
   }
   virtual bool remove(TouchButtonInput touchButtonInput)
   {
      StringMaker jtemp24;
      StringMaker jtemp25;
      StringMaker jtemp26;
        bool isRemoved;
        isRemoved = CurrentlyPressedTouchButtonSingleton::remove(touchButtonInput);
        this.listString = this.list.toString();
        jtemp26 = (StringMaker { }).jinit_StringMaker_0();
        jtemp25 = jtemp26.append(this.listString);
        jtemp24 = jtemp25.append(this.appendText);
        this.string = jtemp24.toString();
        return isRemoved;
   }
   virtual void add(TouchButtonInput touchButtonInput)
   {
      StringMaker jtemp27;
      StringMaker jtemp28;
      StringMaker jtemp29;
        CurrentlyPressedTouchButtonSingleton::add(touchButtonInput);
        this.listString = this.list.toString();
        jtemp29 = (StringMaker { }).jinit_StringMaker_0();
        jtemp28 = jtemp29.append(this.listString);
        jtemp27 = jtemp28.append(this.appendText);
        this.string = jtemp27.toString();
   }
   virtual JString toString()
   {
        return this.string;
   }
};

CurrentlyPressedTouchButtonSingletonDebug CurrentlyPressedTouchButtonSingletonDebug_instanceC;

void CurrentlyPressedTouchButtonSingletonDebug_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   CurrentlyPressedTouchButtonSingletonDebug_instanceC = (CurrentlyPressedTouchButtonSingletonDebug { }).jinit_CurrentlyPressedTouchButtonSingletonDebug_0();
}

CurrentlyPressedTouchButtonSingleton CurrentlyPressedTouchButtonSingletonDebug_getInstance()
{
        return (CurrentlyPressedTouchButtonSingletonDebug_jclinit(), CurrentlyPressedTouchButtonSingletonDebug_instanceC);
}


