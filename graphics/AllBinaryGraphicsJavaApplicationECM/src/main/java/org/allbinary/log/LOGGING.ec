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
// package org.allbinary.log
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicArrayListD"
import "BasicArrayList"

public class LOGGING : JObject
{
public:
   JString name;
   LOGGING jinit_LOGGING_1(JString value)
   {
      jinit_JObject_0();
      {
        this.name = value;
        (LOGGING_jclinit(), LOGGING_logging).add(value);
      }
      return this;
   }
   virtual JString toString()
   {
        return this.name;
   }
};

BasicArrayList LOGGING_logging;
LOGGING LOGGING_GRAPHICSPAINT;
LOGGING LOGGING_GRAPHICSCREATION;
LOGGING LOGGING_GRAPHICSDELETION;
LOGGING LOGGING_LOADINGERROR;
LOGGING LOGGING_MENUEVENT;
LOGGING LOGGING_MOUSEEVENT;
LOGGING LOGGING_KEYEVENT;
LOGGING LOGGING_ACTIONEVENT;
LOGGING LOGGING_ADJUSTMENTEVENT;
LOGGING LOGGING_COMPONENTEVENT;
LOGGING LOGGING_CONTAINEREVENT;
LOGGING LOGGING_FOCUSEVENT;
LOGGING LOGGING_HIERARCHYEVENT;
LOGGING LOGGING_INPUTEVENT;
LOGGING LOGGING_INVOCATIONEVENT;
LOGGING LOGGING_ITEMEVENT;
LOGGING LOGGING_PAINTEVENT;
LOGGING LOGGING_TEXTEVENT;
LOGGING LOGGING_WINDOWEVENT;

void LOGGING_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   LOGGING_logging = (BasicArrayListD { }).jinit_BasicArrayListD_0();
   
   LOGGING_GRAPHICSPAINT = (LOGGING { }).jinit_LOGGING_1(JR_lit("Graphics Paint"));
   
   LOGGING_GRAPHICSCREATION = (LOGGING { }).jinit_LOGGING_1(JR_lit("Graphics Creation"));
   
   LOGGING_GRAPHICSDELETION = (LOGGING { }).jinit_LOGGING_1(JR_lit("Graphics Deletion"));
   
   LOGGING_LOADINGERROR = (LOGGING { }).jinit_LOGGING_1(JR_lit("Loading Error"));
   
   LOGGING_MENUEVENT = (LOGGING { }).jinit_LOGGING_1(JR_lit("Menu Action Event"));
   
   LOGGING_MOUSEEVENT = (LOGGING { }).jinit_LOGGING_1(JR_lit("Mouse Action Event"));
   
   LOGGING_KEYEVENT = (LOGGING { }).jinit_LOGGING_1(JR_lit("Keyboard Action Event"));
   
   LOGGING_ACTIONEVENT = (LOGGING { }).jinit_LOGGING_1(JR_lit("Action Event"));
   
   LOGGING_ADJUSTMENTEVENT = (LOGGING { }).jinit_LOGGING_1(JR_lit("Adjustment Action Event"));
   
   LOGGING_COMPONENTEVENT = (LOGGING { }).jinit_LOGGING_1(JR_lit("Component Action Event"));
   
   LOGGING_CONTAINEREVENT = (LOGGING { }).jinit_LOGGING_1(JR_lit("Container Action Event"));
   
   LOGGING_FOCUSEVENT = (LOGGING { }).jinit_LOGGING_1(JR_lit("Focus Action Event"));
   
   LOGGING_HIERARCHYEVENT = (LOGGING { }).jinit_LOGGING_1(JR_lit("Hierarchy Action Event"));
   
   LOGGING_INPUTEVENT = (LOGGING { }).jinit_LOGGING_1(JR_lit("Input Action Event"));
   
   LOGGING_INVOCATIONEVENT = (LOGGING { }).jinit_LOGGING_1(JR_lit("Invocation Action Event"));
   
   LOGGING_ITEMEVENT = (LOGGING { }).jinit_LOGGING_1(JR_lit("Item Action Event"));
   
   LOGGING_PAINTEVENT = (LOGGING { }).jinit_LOGGING_1(JR_lit("Paint Action Event"));
   
   LOGGING_TEXTEVENT = (LOGGING { }).jinit_LOGGING_1(JR_lit("Text Action Event"));
   
   LOGGING_WINDOWEVENT = (LOGGING { }).jinit_LOGGING_1(JR_lit("Window Action Event"));
}

bool LOGGING_contains(LOGGING logType)
{
        return (LOGGING_jclinit(), LOGGING_logging).contains(logType.toString());
}


