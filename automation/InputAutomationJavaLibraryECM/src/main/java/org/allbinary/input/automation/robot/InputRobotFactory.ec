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
// package org.allbinary.input.automation.robot
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "CommonStrings"
import "StdUtil"
import "ABHashtable"
import "HelpSetListener"
import "GraphicsEnvironment"
import "GraphicsDevice"
import "InputRobotInterface"
import "InputRobot"
import "HelpSet"
import "JavaHelpSetNotifier"
import "HelpSetEvent"
import "Set"
import "Iterator"
import "Collection"
import "InterfaceUtil"
import "SecuredNativeLibraryInterface"

public class InputRobotFactory : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   ABHashtable hashtable;
   HelpSetListener helpSetListenerInterface;

   void jfields_InputRobotFactory()
   {
      StdUtil jtemp1;
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    jtemp1 = StdUtil_getInstance();
    this.hashtable = jtemp1.createHashtable();
   }
   InputRobotFactory jinit_InputRobotFactory_0()
   {
      ABHashtable jtemp2;
      jinit_JObject_0();
      jfields_InputRobotFactory();
      {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            GraphicsEnvironment graphenv;
            GraphicsDevice * screens;
            JObject inputRobotInterface;
            graphenv = GraphicsEnvironment_getLocalGraphicsEnvironment();
            screens = graphenv.getScreenDevices();
            inputRobotInterface = null;
            { int i; for (i = 0; i < JR_len(screens); i++) {
                inputRobotInterface = ((JObject)((InputRobot { }).jinit_InputRobot_1(screens[i])));
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Adding Robot: ")), JR_ofString(((JString)((void * (*)(void *))JR_method(inputRobotInterface, "getName"))(inputRobotInterface)))), this, JR_lit("getRobots"));
                jtemp2 = this.get__0();
                jtemp2.put(((JString)((void * (*)(void *))JR_method(inputRobotInterface, "getName"))(inputRobotInterface)), inputRobotInterface);
            } }
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Number Of Robots: ")), JR_ofInt(this.hashtable.size())), this, JR_lit("getRobots"));
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.putF(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
      }
      return this;
   }
   virtual void addListener(HelpSetListener helpSetListenerInterface)
   {
        this.helpSetListenerInterface = helpSetListenerInterface;
   }
   virtual void add(JObject inputRobotInterface)
   {
      ABHashtable jtemp3;
        HelpSet helpSet;
        this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Adding InputRobotInterface: ")), JR_ofString(((JString)((void * (*)(void *))JR_method(inputRobotInterface, "getName"))(inputRobotInterface)))), this, JR_lit("add"));
        jtemp3 = this.get__0();
        jtemp3.put(((JString)((void * (*)(void *))JR_method(inputRobotInterface, "getName"))(inputRobotInterface)), inputRobotInterface);
        helpSet = ((HelpSet)((void * (*)(void *))JR_method(inputRobotInterface, "getHelpSet"))(inputRobotInterface));
        if (this.helpSetListenerInterface != null) {
            if (helpSet != null) {
                if (!JavaHelpSetNotifier_isNotified(helpSet)) {
                    HelpSetEvent helpSetEvent;
                    helpSetEvent = (HelpSetEvent { }).jinit_HelpSetEvent_3(this, helpSet, HelpSetEvent_HELPSET_ADDED);
                    this.helpSetListenerInterface.helpSetAdded(helpSetEvent);
                }
            } else {
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Null HelpSet For: ")), JR_ofString(((JString)((void * (*)(void *))JR_method(inputRobotInterface, "getName"))(inputRobotInterface)))), this, JR_lit("add"));
            }
        } else {
            this.logUtil.putF(JR_lit("No HelpSet Listener"), this, JR_lit("add"));
        }
   }
   virtual void loadLibraries_0()
   {
      ABHashtable jtemp4;
      InputRobotFactory jtemp5;
        JObject set_;
        JObject * nameArray;
        int size;
        jtemp4 = this.get__0();
        set_ = jtemp4.keySet();
        this.logUtil.putF(JR_lit("Loading Libraries"), this, JR_lit("loadLibraries"));
        nameArray = ((JObject *)((void * (*)(void *))JR_method(set_, "toArray"))(set_));
        size = JR_len(nameArray);
        { int index; for (index = 0; index < size; index++) {
            JObject inputRobotInterface;
            jtemp5 = InputRobotFactory_getInstance();
            inputRobotInterface = jtemp5.get__1(((JString)(nameArray[index])));
            InputRobotFactory_loadLibrary(inputRobotInterface);
        } }
   }
   virtual void unloadLibraries()
   {
      ABHashtable jtemp6;
        JObject set_;
        JObject inputRobotInterface;
        JObject * inputRobotArray;
        int size;
        this.logUtil.putF(JR_lit("Unloading Libraries"), this, JR_lit("unloadLibraries"));
        jtemp6 = this.get__0();
        set_ = jtemp6.keySet();
        inputRobotInterface = null;
        inputRobotArray = ((JObject *)((void * (*)(void *))JR_method(set_, "toArray"))(set_));
        size = JR_len(inputRobotArray);
        { int index; for (index = 0; index < size; index++) {
            inputRobotInterface = this.get__1(((JString)(inputRobotArray[index])));
            if (InterfaceUtil_isImplemented_2_ClassObject(JR_classOf(class(JObject)), inputRobotInterface)) {
                JObject securedNativeLibraryInterface;
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Unloading Library: ")), JR_ofString(((JString)((void * (*)(void *))JR_method(inputRobotInterface, "getName"))(inputRobotInterface)))), this, JR_lit("unloadLibraries"));
                securedNativeLibraryInterface = ((JObject)(inputRobotInterface));
                ((void (*)(void *))JR_method(securedNativeLibraryInterface, "unload"))(securedNativeLibraryInterface);
            }
        } }
   }
   virtual ABHashtable get__0()
   {
        return this.hashtable;
   }
   virtual JObject get__1(JString name)
   {
        this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Getting Robot: ")), JR_ofString(name)), this, JR_lit("getRobots"));
        return ((JObject)(this.hashtable.get_(name)));
   }
};

InputRobotFactory InputRobotFactory_inputRobotFactory;

void InputRobotFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   InputRobotFactory_inputRobotFactory = (InputRobotFactory { }).jinit_InputRobotFactory_0();
}

InputRobotFactory InputRobotFactory_getInstance()
{
        return (InputRobotFactory_jclinit(), InputRobotFactory_inputRobotFactory);
}

void InputRobotFactory_loadLibraries_1(JObject collection)
{
        LogUtil logUtil;
        JObject iterator;
        logUtil = LogUtil_getInstance();
        logUtil.putF(JR_lit("Loading Libraries"), JR_lit("InputRobotFactory"), JR_lit("loadLibraries"));
        iterator = ((JObject)((void * (*)(void *))JR_method(collection, "iterator"))(collection));
        while (((bool (*)(void *))JR_method(iterator, "hasNext"))(iterator)) {
            InputRobotFactory_loadLibrary(((JObject)(((JObject)((void * (*)(void *))JR_method(iterator, "next"))(iterator)))));
        }
}

void InputRobotFactory_loadLibrary(JObject inputRobotInterface)
{
        LogUtil logUtil;
        logUtil = LogUtil_getInstance();
        if (InterfaceUtil_isImplemented_2_ClassObject(JR_classOf(class(JObject)), inputRobotInterface)) {
            JObject securedNativeLibraryInterface;
            logUtil.putF(JR_concat(JR_ofString(JR_lit("Loading Library: ")), JR_ofString(((JString)((void * (*)(void *))JR_method(inputRobotInterface, "getName"))(inputRobotInterface)))), JR_lit("InputRobotFactory"), JR_lit("loadLibraries"));
            securedNativeLibraryInterface = ((JObject)(inputRobotInterface));
            ((void (*)(void *))JR_method(securedNativeLibraryInterface, "load"))(securedNativeLibraryInterface);
        }
}


