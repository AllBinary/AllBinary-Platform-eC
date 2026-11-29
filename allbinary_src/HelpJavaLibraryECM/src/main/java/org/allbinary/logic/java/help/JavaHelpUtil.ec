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
// package org.allbinary.logic.java.help
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "Point"
import "Dimension"
import "ActionEvent"
import "JLabel"
import "CommonStrings"
import "File"
import "URI"
import "URL"
import "HelpSet"
import "HelpBroker"
import "CSH_DisplayHelpFromSource"

public class JavaHelpUtil : JObject
{
public:
   LogUtil logUtil;
   Point point;
   Dimension dimension;
   ActionEvent contextSensitiveHelpActionEvent;
   CommonStrings commonStrings;

   void jfields_JavaHelpUtil()
   {
    this.logUtil = LogUtil_getInstance();
    this.point = (Point { }).jinit_Point_2(0, 0);
    this.dimension = (Dimension { }).jinit_Dimension_2(640, 480);
    this.contextSensitiveHelpActionEvent = (ActionEvent { }).jinit_ActionEvent_3((JLabel { }).jinit_JLabel_0(), ActionEvent_ACTION_FIRST, null);
    this.commonStrings = CommonStrings_getInstance();
   }
   JavaHelpUtil jinit_JavaHelpUtil_0()
   {
      jinit_JObject_0();
      jfields_JavaHelpUtil();
      {
      }
      return this;
   }
   virtual HelpSet getHelpSet_1_String(JString filePath)
   {
      File jtemp1;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            URI helpSetURI;
            URL helpSetURL;
            jtemp1 = (File { }).jinit_File_1(filePath);
            helpSetURI = jtemp1.toURI();
            helpSetURL = helpSetURI.toURL();
            { HelpSet jreturnValue = this.getHelpSet_1_URL(helpSetURL); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, JavaHelpUtil_getInstance(), JR_lit("set"), e);
            return null;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual HelpSet getHelpSet_1_URL(URL url)
   {
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            { HelpSet jreturnValue = (HelpSet { }).jinit_HelpSet_2(null, url); JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            this.logUtil.put(this.commonStrings.EXCEPTION, JavaHelpUtil_getInstance(), JR_lit("set"), e);
            return null;
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual void show(HelpSet helpSet)
   {
      CSH_DisplayHelpFromSource jtemp2;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            HelpBroker helpBroker;
            helpBroker = helpSet.createHelpBroker();
            helpBroker.setLocation(this.point);
            helpBroker.setSize(this.dimension);
            jtemp2 = (CSH_DisplayHelpFromSource { }).jinit_CSH_DisplayHelpFromSource_1(helpBroker);
            jtemp2.actionPerformed(this.contextSensitiveHelpActionEvent);
            this.logUtil.putF(JR_lit("CSH Action"), JavaHelpUtil_getInstance(), JR_lit("show"));
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            this.logUtil.put(this.commonStrings.EXCEPTION, JavaHelpUtil_getInstance(), JR_lit("show"), e);
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
};

JavaHelpUtil JavaHelpUtil_instance;

void JavaHelpUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   JavaHelpUtil_instance = (JavaHelpUtil { }).jinit_JavaHelpUtil_0();
}

JavaHelpUtil JavaHelpUtil_getInstance()
{
        return (JavaHelpUtil_jclinit(), JavaHelpUtil_instance);
}

void JavaHelpUtil_main_(JString * args)
{
        {
            JR_Frame jtry4;
            Throwable jrethrow4 = null;
            JR_push(&jtry4);
            if (setjmp(jtry4.buf) == 0) {
            JavaHelpUtil javaHelpUtil;
            javaHelpUtil = JavaHelpUtil_getInstance();
            javaHelpUtil.show(javaHelpUtil.getHelpSet_1_String(JR_lit("G:/mnt/bc/mydev/working/automation/InputAutomationJavaApplication/AllBinaryInputAutomationHelp/AllBinaryInputAutomation.hs")));
            JR_pop(&jtry4);
            } else {
            Throwable jcaught4 = jtry4.exception;
            if (JR_isA(jcaught4, class(Exception))) {
            Exception e = (Exception)jcaught4;
            }
            else jrethrow4 = jcaught4;
            }
            if (jrethrow4 != null) JR_throw(jrethrow4);
        }
}


