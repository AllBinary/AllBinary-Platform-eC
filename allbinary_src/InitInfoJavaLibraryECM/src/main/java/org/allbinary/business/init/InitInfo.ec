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
// package org.allbinary.business.init
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AbPath"
import "InitInfoEntity"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "PreLogUtil"
import "InitException"
import "StringUtil"
import "HashMap"
import "BooleanUtil"
import "StdUtil"

public class InitInfo : JObject
{
public:
   JString TESTING;
   JString MAINPATH;
   JString TESTHTMLPATH;
   JString testing;
   AbPath mainPath;
   AbPath testHtmlPath;
   bool hasRead;

   void jfields_InitInfo()
   {
    this.TESTING = JR_lit("TESTING");
    this.MAINPATH = JR_lit("MAINPATH");
    this.TESTHTMLPATH = JR_lit("TESTHTMLPATH");
    this.testing = null;
    this.mainPath = null;
    this.testHtmlPath = null;
    this.hasRead = false;
   }
   InitInfo jinit_InitInfo_0()
   {
      jinit_JObject_0();
      jfields_InitInfo();
      {
      }
      return this;
   }
   virtual void set__0()
   {
      LogConfigTypeFactory jtemp1;
      LogConfigTypeFactory jtemp2;
      LogConfigTypeFactory jtemp3;
      LogConfigTypeFactory jtemp4;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            InitInfoEntity initInfoEntity;
            initInfoEntity = (InitInfoEntity { }).jinit_InitInfoEntity_0();
            jtemp1 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.PRELOADER)) {
                PreLogUtil_put(JR_lit("created entity"), JR_lit("InitInfo"), JR_lit("set()"));
            }
            if (!initInfoEntity.is()) {
                jtemp3 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.PRELOADER)) {
                    PreLogUtil_put(JR_lit("adding"), JR_lit("InitInfo"), JR_lit("set()"));
                }
                initInfoEntity.add();
            } else {
                jtemp2 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.PRELOADER)) {
                    PreLogUtil_put(JR_lit("update"), JR_lit("InitInfo"), JR_lit("set()"));
                }
                initInfoEntity.update();
            }
            this.hasRead = false;
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp4 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.PRELOADERERROR)) {
                PreLogUtil_putOE(JR_lit("error"), JR_lit("InitInfo"), JR_lit("set()"), e);
            }
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual void set__1(HashMap hashMap)
   {
      StringUtil jtemp5;
      StringUtil jtemp6;
      LogConfigTypeFactory jtemp7;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            this.testing = ((JString)(hashMap.get_(this.TESTING)));
            jtemp5 = StringUtil_getInstance();
            this.mainPath = (AbPath { }).jinit_AbPath_2(((JString)(hashMap.get_(this.MAINPATH))), jtemp5.EMPTY_STRING);
            jtemp6 = StringUtil_getInstance();
            this.testHtmlPath = (AbPath { }).jinit_AbPath_2(((JString)(hashMap.get_(this.TESTHTMLPATH))), jtemp6.EMPTY_STRING);
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp7 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp7.PRELOADERERROR)) {
                PreLogUtil_putOE(JR_lit("error"), JR_lit("InitInfo"), JR_lit("set()"), e);
            }
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   void get_()
   {
      LogConfigTypeFactory jtemp8;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            InitInfoEntity initInfoEntity;
            this.testing = null;
            this.mainPath = null;
            this.testHtmlPath = null;
            initInfoEntity = (InitInfoEntity { }).jinit_InitInfoEntity_0();
            initInfoEntity.get_();
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            jtemp8 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp8.PRELOADERERROR)) {
                PreLogUtil_putOE(JR_lit("error"), JR_lit("InitInfo"), JR_lit("set()"), e);
            }
            return;
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
   virtual void setHasRead(bool value)
   {
        this.hasRead = value;
   }
   void updateIfNeeded()
   {
      LogConfigTypeFactory jtemp9;
        {
            JR_Frame jtry4;
            Throwable jrethrow4 = null;
            JR_push(&jtry4);
            if (setjmp(jtry4.buf) == 0) {
            if (!this.hasRead) {
                this.hasRead = true;
                this.get_();
            }
            JR_pop(&jtry4);
            } else {
            Throwable jcaught4 = jtry4.exception;
            if (JR_isA(jcaught4, class(Exception))) {
            Exception e = (Exception)jcaught4;
            jtemp9 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp9.PRELOADERERROR)) {
                PreLogUtil_putOE(JR_lit("error"), JR_lit("InitInfo"), JR_lit("updateIfNeeded()"), e);
            }
            return;
            }
            else jrethrow4 = jcaught4;
            }
            if (jrethrow4 != null) JR_throw(jrethrow4);
        }
   }
   virtual bool isTesting()
   {
      BooleanUtil jtemp10;
      LogConfigTypeFactory jtemp11;
        {
            JR_Frame jtry5;
            Throwable jrethrow5 = null;
            JR_push(&jtry5);
            if (setjmp(jtry5.buf) == 0) {
            this.updateIfNeeded();
            jtemp10 = BooleanUtil_getInstance();
            { bool jreturnValue = jtemp10.getFromString(this.testing); JR_pop(&jtry5); return jreturnValue; }
            JR_pop(&jtry5);
            } else {
            Throwable jcaught5 = jtry5.exception;
            if (JR_isA(jcaught5, class(Exception))) {
            Exception e = (Exception)jcaught5;
            jtemp11 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp11.PRELOADERERROR)) {
                PreLogUtil_putOE(JR_lit("error"), JR_lit("InitInfo"), JR_lit("updateIfNeeded()"), e);
            }
            return false;
            }
            else jrethrow5 = jcaught5;
            }
            if (jrethrow5 != null) JR_throw(jrethrow5);
        }
   }
   virtual JString getTesting()
   {
        this.updateIfNeeded();
        return this.testing;
   }
   virtual JString getTestHtmlPath()
   {
        this.updateIfNeeded();
        if (this.testHtmlPath != null) {
            return this.testHtmlPath.toString();
        } else {
            return null;
        }
   }
   virtual JString getMainPath()
   {
        this.updateIfNeeded();
        if (this.mainPath != null) {
            return this.mainPath.toString();
        } else {
            return null;
        }
   }
   virtual void setTesting(JString value)
   {
        this.testing = value;
   }
   virtual void setTestHtmlPath(AbPath value)
   {
        this.testHtmlPath = value;
   }
   virtual void setMainPath(AbPath value)
   {
        this.mainPath = value;
   }
   virtual bool isMainPathValid(AbPath abPath)
   {
        return true;
   }
   virtual bool isTestHtmlPathValid(AbPath abPath)
   {
        return true;
   }
   virtual bool isTestingValid(JString testing)
   {
      BooleanUtil jtemp12;
        jtemp12 = BooleanUtil_getInstance();
        return jtemp12.isStringBoolean(testing);
   }
   virtual HashMap toHashMap()
   {
      StdUtil jtemp13;
        HashMap hashMap;
        jtemp13 = StdUtil_getInstance();
        hashMap = jtemp13.createHashMap();
        hashMap.put(this.TESTING, this.getTesting());
        hashMap.put(this.MAINPATH, this.getMainPath());
        hashMap.put(this.TESTHTMLPATH, this.getTestHtmlPath());
        return hashMap;
   }
};

InitInfo InitInfo_instance;

void InitInfo_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   InitInfo_instance = (InitInfo { }).jinit_InitInfo_0();
}

InitInfo InitInfo_getInstance()
{
        return (InitInfo_jclinit(), InitInfo_instance);
}


