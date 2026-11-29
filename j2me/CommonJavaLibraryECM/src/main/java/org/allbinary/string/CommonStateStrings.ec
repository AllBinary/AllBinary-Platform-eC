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
// package org.allbinary.string
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class CommonStateStrings : JObject
{
public:
   JString CONTEXT;
   JString FINISH;
   JString CREATE;
   JString START;
   JString RESTART;
   JString RESUME;
   JString PAUSE;
   JString STOP;
   JString DESTROY;
   JString BIND;
   JString ON_SAVE_INSTANCE_STATE;
   JString ON_START_COMMAND;

   void jfields_CommonStateStrings()
   {
    this.CONTEXT = JR_lit("Context: ");
    this.FINISH = JR_lit("finish");
    this.CREATE = JR_lit("onCreate");
    this.START = JR_lit("onStart");
    this.RESTART = JR_lit("onRestart");
    this.RESUME = JR_lit("onResume");
    this.PAUSE = JR_lit("onPause");
    this.STOP = JR_lit("onStop");
    this.DESTROY = JR_lit("onDestroy");
    this.BIND = JR_lit("onBind");
    this.ON_SAVE_INSTANCE_STATE = JR_lit("onSaveInstanceState");
    this.ON_START_COMMAND = JR_lit("onStartCommand");
   }

   CommonStateStrings jinit_CommonStateStrings_0()
   {
      jinit_JObject_0();
      jfields_CommonStateStrings();
      return this;
   }
};

CommonStateStrings CommonStateStrings_instance;

void CommonStateStrings_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   CommonStateStrings_instance = (CommonStateStrings { }).jinit_CommonStateStrings_0();
}

CommonStateStrings CommonStateStrings_getInstance()
{
        return (CommonStateStrings_jclinit(), CommonStateStrings_instance);
}


