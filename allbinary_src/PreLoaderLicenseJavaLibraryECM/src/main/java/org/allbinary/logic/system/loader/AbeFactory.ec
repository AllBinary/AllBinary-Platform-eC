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
// package org.allbinary.logic.system.loader
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "LicensingException"
import "AbeClientInformationInterface"
import "Constructor"
import "WebappClassLoaderInfo"
import "AbeClassLoader"
import "AbKeys"
import "StringMaker"
import "CommonSeps"
import "ConstructorUtil"

public class AbeFactory : JObject
{
public:
   LogUtil logUtil;
   bool useCustomLoader;

   void jfields_AbeFactory()
   {
    this.logUtil = LogUtil_getInstance();
    this.useCustomLoader = false;
   }
   AbeFactory jinit_AbeFactory_0()
   {
      jinit_JObject_0();
      jfields_AbeFactory();
      {
      }
      return this;
   }
   virtual JObject getInstance2(JObject abeClientInformation, JString className)
   {
      JClass jtemp1;
      LogConfigTypeFactory jtemp2;
      LogConfigTypeFactory jtemp3;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            jtemp1 = this.getClass(abeClientInformation, className);
            { JObject jreturnValue = jtemp1.newInstance(); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(LicensingException))) {
            LicensingException e = (LicensingException)jcaught1;
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.LOADERERROR)) {
                this.logUtil.put(JR_concat(JR_ofString(JR_lit("Failure for: ")), JR_ofString(className)), this, JR_lit("getInstance(classname)"), e);
            }
            JR_throw(e);
            }
            else if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.LOADERERROR)) {
                this.logUtil.put(JR_concat(JR_ofString(JR_lit("Failure for: ")), JR_ofString(className)), this, JR_lit("getInstance(classname)"), e);
            }
            return null;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual JObject getInstance4(JObject abeClientInformation, JString className, JClass * classes, JObject * params)
   {
      AbKeys jtemp4;
      LogConfigTypeFactory jtemp5;
      CommonSeps jtemp6;
      CommonSeps jtemp7;
      LogConfigTypeFactory jtemp8;
      CommonSeps jtemp9;
      CommonSeps jtemp10;
        Constructor constructor;
        constructor = null;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            ClassLoader parent;
            parent = WebappClassLoaderInfo_getLoader();
            if (this.useCustomLoader) {
                ClassLoader loader;
                JClass myClass;
                jtemp4 = AbKeys_getInstance();
                loader = (AbeClassLoader { }).jinit_AbeClassLoader_2(parent, jtemp4.getKey(abeClientInformation, className));
                myClass = loader.loadClass(className);
                constructor = myClass.getConstructor((void *)(classes));
                { JObject jreturnValue = constructor.newInstance((void *)(params)); JR_pop(&jtry2); return jreturnValue; }
            } else {
                JClass myClass;
                myClass = parent.loadClass(className);
                constructor = myClass.getConstructor((void *)(classes));
                { JObject jreturnValue = constructor.newInstance((void *)(params)); JR_pop(&jtry2); return jreturnValue; }
            }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(LicensingException))) {
            LicensingException e = (LicensingException)jcaught2;
            jtemp5 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.LOADERERROR)) {
                StringMaker stringBuffer;
                stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                stringBuffer.append(JR_lit("Failure for: "));
                stringBuffer.append(className);
                jtemp6 = CommonSeps_getInstance();
                stringBuffer.append(jtemp6.SPACE);
                jtemp7 = CommonSeps_getInstance();
                stringBuffer.append(ConstructorUtil_view(constructor, jtemp7.NEW_LINE));
                this.logUtil.put(stringBuffer.toString(), this, JR_lit("getInstance(className,params)"), e);
            }
            JR_throw(e);
            }
            else if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp8 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp8.LOADERERROR)) {
                StringMaker stringBuffer;
                stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                stringBuffer.append(JR_lit("Failure for: "));
                stringBuffer.append(className);
                jtemp9 = CommonSeps_getInstance();
                stringBuffer.append(jtemp9.SPACE);
                jtemp10 = CommonSeps_getInstance();
                stringBuffer.append(ConstructorUtil_view(constructor, jtemp10.NEW_LINE));
                this.logUtil.put(stringBuffer.toString(), this, JR_lit("getInstance(className,params)"), e);
            }
            return null;
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual JClass getClass(JObject abeClientInformation, JString className)
   {
      AbKeys jtemp11;
      LogConfigTypeFactory jtemp12;
      LogConfigTypeFactory jtemp13;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            ClassLoader parent;
            parent = WebappClassLoaderInfo_getLoader();
            if (this.useCustomLoader) {
                ClassLoader loader;
                JClass c;
                jtemp11 = AbKeys_getInstance();
                loader = (AbeClassLoader { }).jinit_AbeClassLoader_2(parent, jtemp11.getKey(abeClientInformation, className));
                c = loader.loadClass(className);
                { JClass jreturnValue = c; JR_pop(&jtry3); return jreturnValue; }
            } else {
                JClass c;
                c = parent.loadClass(className);
                { JClass jreturnValue = c; JR_pop(&jtry3); return jreturnValue; }
            }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(LicensingException))) {
            LicensingException e = (LicensingException)jcaught3;
            jtemp12 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp12.LOADERERROR)) {
                this.logUtil.put(JR_concat(JR_ofString(JR_lit("Failure for: ")), JR_ofString(className)), this, JR_lit("getClass(className)"), e);
            }
            JR_throw(e);
            }
            else if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            jtemp13 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp13.LOADERERROR)) {
                this.logUtil.put(JR_concat(JR_ofString(JR_lit("Failure for: ")), JR_ofString(className)), this, JR_lit("getClass(className)"), e);
            }
            return null;
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
};

AbeFactory AbeFactory_instance;

void AbeFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AbeFactory_instance = (AbeFactory { }).jinit_AbeFactory_0();
}

AbeFactory AbeFactory_getInstance()
{
        return (AbeFactory_jclinit(), AbeFactory_instance);
}


