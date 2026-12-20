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
// package org.allbinary.midlet
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "MIDlet"
import "CommandListener"
import "NullUtil"
import "LogUtil"
import "CommonStrings"
import "StdUtil"
import "ABHashtable"
import "StringUtil"
import "NullCanvas"
import "StringMaker"
import "Display"
import "Displayable"
import "ForcedLogUtil"
import "EventStrings"
import "MIDletStateChangeException"
import "PreLogUtil"
import "Memory"
import "CommonLabels"
import "Command"

public class AllBinaryMidlet : MIDlet
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   JString SET_DISPLAY;
   JString SETTING_;
   JString _DISPLAY__;
   JString SETTING_NO_TITLE;
   ABHashtable hashtable;
   bool midletDestroyed;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "CommandListener") || MIDlet::jimplements(jname);
   }

   void jfields_AllBinaryMidlet()
   {
      StdUtil jtemp3;
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.SET_DISPLAY = JR_lit("setDisplay");
    this.SETTING_ = JR_lit("Setting: ");
    this._DISPLAY__ = JR_lit(" Display: ");
    this.SETTING_NO_TITLE = JR_lit("Setting: No Title, Display: ");
    jtemp3 = StdUtil_getInstance();
    this.hashtable = jtemp3.createHashtable();
   }
   AllBinaryMidlet jinit_AllBinaryMidlet_0()
   {
      jinit_MIDlet_0();
      jfields_AllBinaryMidlet();
      {
        this.logUtil.putF(this.commonStrings.CONSTRUCTOR, this, JR_lit("AllBinaryMidlet::AllBinaryMidlet"));
      }
      return this;
   }
   virtual void setDisplay(Displayable newDisplay)
   {
      StringUtil jtemp4;
      StringMaker jtemp5;
      StringMaker jtemp6;
      StringMaker jtemp7;
      StringMaker jtemp8;
      StringMaker jtemp9;
      StringUtil jtemp10;
        JString title;
        Display display;
        jtemp4 = StringUtil_getInstance();
        title = jtemp4.EMPTY_STRING;
        if (newDisplay != (NullCanvas_jclinit(), NullCanvas_NULL_CANVAS)) {
            title = newDisplay.getTitle_0();
            jtemp9 = (StringMaker { }).jinit_StringMaker_0();
            jtemp8 = jtemp9.append(this.SETTING_);
            jtemp10 = StringUtil_getInstance();
            jtemp7 = jtemp8.append(title);
            jtemp6 = jtemp7.append(this._DISPLAY__);
            jtemp5 = jtemp6.append(jtemp10.toString1(newDisplay));
            this.logUtil.putF(jtemp5.toString(), this, this.SET_DISPLAY);
        }
        display = this.getDisplay();
        display.setCurrent_1_Displayable(newDisplay);
   }
   virtual Display getDisplay()
   {
        return Display_getDisplay_1_MIDlet(this);
   }
   virtual Displayable getCurrentDisplayable()
   {
      Display jtemp11;
        jtemp11 = Display_getDisplay_1_MIDlet(this);
        return jtemp11.getCurrent_0();
   }
   virtual void setDestroyed(bool destroyed)
   {
        this.midletDestroyed = destroyed;
   }
   virtual bool isDestroyed()
   {
        return this.midletDestroyed;
   }
   virtual void startApp_0()
   {
      EventStrings jtemp12;
        jtemp12 = EventStrings_getInstance();
        ForcedLogUtil_log(jtemp12.PERFORMANCE_MESSAGE, this);
   }
   virtual void pauseApp_0()
   {
      EventStrings jtemp13;
        jtemp13 = EventStrings_getInstance();
        ForcedLogUtil_log(jtemp13.PERFORMANCE_MESSAGE, this);
   }
   virtual void destroyAppInRunnable(bool unconditional, bool isProgress)
   {
   }
   virtual void destroyApp_1_boolean(bool unconditional)
   {
        JString METHOD_NAME;
        METHOD_NAME = JR_lit("AllBinaryMidlet::destroyApp");
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            this.logUtil.putF(this.commonStrings.START, this, METHOD_NAME);
            PreLogUtil_put(Memory_getInfo(), this, METHOD_NAME);
            this.setDestroyed(true);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, METHOD_NAME, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual void setStartStateHashtable(ABHashtable hashtable)
   {
      StringMaker jtemp14;
      StringMaker jtemp15;
      StringMaker jtemp16;
      CommonLabels jtemp17;
      StringUtil jtemp18;
        jtemp17 = CommonLabels_getInstance();
        jtemp18 = StringUtil_getInstance();
        jtemp16 = (StringMaker { }).jinit_StringMaker_0();
        jtemp15 = jtemp16.append(jtemp17.START_LABEL);
        jtemp14 = jtemp15.append(jtemp18.toString1(hashtable));
        this.logUtil.putF(jtemp14.toString(), this, JR_lit("setStartStateHashtable"));
        this.hashtable = hashtable;
   }
   virtual ABHashtable getStartStateHashtable()
   {
      StringMaker jtemp19;
      StringMaker jtemp20;
      StringMaker jtemp21;
      CommonLabels jtemp22;
      StringUtil jtemp23;
        jtemp22 = CommonLabels_getInstance();
        jtemp23 = StringUtil_getInstance();
        jtemp21 = (StringMaker { }).jinit_StringMaker_0();
        jtemp20 = jtemp21.append(jtemp22.START_LABEL);
        jtemp19 = jtemp20.append(jtemp23.toString1(this.hashtable));
        this.logUtil.putF(jtemp19.toString(), this, JR_lit("getStartStateHashtable"));
        return this.hashtable;
   }
   virtual ABHashtable getCurrentStateHashtable()
   {
      StdUtil jtemp24;
        this.logUtil.putF(this.commonStrings.START, this, JR_lit("getStateHashtable"));
        jtemp24 = StdUtil_getInstance();
        return jtemp24.NULL_TABLE;
   }
   virtual void commandAction_2_CommandDisplayable(Command command, Displayable displayable)
   {
   }
};

JObject AllBinaryMidlet_NULL_ALLBINARY_MIDLET;

void AllBinaryMidlet_jclinit()
{
   static bool jdone = false;
      NullUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = NullUtil_getInstance();
    
   AllBinaryMidlet_NULL_ALLBINARY_MIDLET = jtemp1.NULL_OBJECT;
}

AllBinaryMidlet AllBinaryMidlet_getNullInstance()
{
      NullUtil jtemp2;
        jtemp2 = NullUtil_getInstance();
        if ((AllBinaryMidlet_jclinit(), AllBinaryMidlet_NULL_ALLBINARY_MIDLET) == jtemp2.NULL_OBJECT) {
            AllBinaryMidlet_NULL_ALLBINARY_MIDLET = (AllBinaryMidlet { }).jinit_AllBinaryMidlet_0();
        }
        return ((AllBinaryMidlet)((AllBinaryMidlet_jclinit(), AllBinaryMidlet_NULL_ALLBINARY_MIDLET)));
}


