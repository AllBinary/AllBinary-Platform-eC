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
// package org.allbinary.logic.communication.log
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogFormatUtil"
import "CommonStrings"
import "JDialog"
import "GridLayout"
import "JScrollPane"
import "JLabel"
import "JTextArea"
import "PreLogUtil"

public class GuiLog : JObject
{
public:
   LogFormatUtil logFormatUtil;
   CommonStrings commonStrings;

   void jfields_GuiLog()
   {
    this.logFormatUtil = LogFormatUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   GuiLog jinit_GuiLog_0()
   {
      jinit_JObject_0();
      jfields_GuiLog();
      {
      }
      return this;
   }
   virtual void showDialog(JString msg)
   {
        JDialog error;
        int size;
        int x;
        error = (JDialog { }).jinit_JDialog_0();
        size = msg.length() * 9;
        x = size;
        if (x > 550) {
            x = 550;
        }
        
        error.getContentPane().setLayout((GridLayout { }).jinit_GridLayout_2(1, 1));
        if (size > 255) {
            int y;
            y = 550;
            error.setSize(x, y);
            
            error.getContentPane().add((JScrollPane { }).jinit_JScrollPane_1((JTextArea { }).jinit_JTextArea_1(msg)));
        } else if (size > 0) {
            int y;
            y = 50;
            error.setSize(x, y);
            
            error.getContentPane().add((JScrollPane { }).jinit_JScrollPane_1((JLabel { }).jinit_JLabel_1(msg)));
        }
        error.show();
   }
   virtual JString put_3_StringObjectString(JString specialMessage, JObject anyType, JString functionName)
   {
        return this.put_4_StringObjectStringException(specialMessage, anyType, functionName, null);
   }
   virtual JString put_4_StringObjectStringException(JString specialMessage, JObject anyType, JString functionName, Exception exception)
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JString data;
            
            data = this.logFormatUtil.get_(specialMessage, JR_getClass(anyType).getName(), functionName, exception);
            this.showDialog(data);
            JR_println(JR_ofString(data));
            { JString jreturnValue = data; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            PreLogUtil_putOE(this.commonStrings.EXCEPTION, this, JR_lit("put"), e);
            return JR_lit("Logging Error");
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual JString put_3_StringStringString(JString specialMessage, JString className, JString functionName)
   {
        return this.put_4_StringStringStringException(specialMessage, className, functionName, null);
   }
   virtual JString put_4_StringStringStringException(JString specialMessage, JString className, JString functionName, Exception exception)
   {
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            JString data;
            data = this.logFormatUtil.get_(specialMessage, className, functionName, exception);
            this.showDialog(data);
            JR_println(JR_ofString(data));
            { JString jreturnValue = data; JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            PreLogUtil_putOE(this.commonStrings.EXCEPTION, this, JR_lit("put"), e);
            return JR_lit("Logging Error");
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
};

GuiLog GuiLog_instance;

void GuiLog_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   GuiLog_instance = (GuiLog { }).jinit_GuiLog_0();
}

GuiLog GuiLog_getInstance()
{
        return (GuiLog_jclinit(), GuiLog_instance);
}


