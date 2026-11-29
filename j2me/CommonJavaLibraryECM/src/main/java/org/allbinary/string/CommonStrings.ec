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

public class CommonStrings : JObject
{
public:
   JString EMPTY;
   JString CREATE_IMAGE;
   JString PLEASE_WAIT;
   JString PLEASE_WAIT_FOR_SERVER;
   JString PERIODS;
   JString LOADING;
   JString CONSTRUCTOR;
   JString START;
   JString END;
   JString EXCEPTION;
   JString EXCEPTION_LABEL;
   JString CLEANUP;
   JString INIT;
   JString CLOSE;
   JString UP;
   JString DOWN;
   JString LEFT;
   JString RIGHT;
   JString * DIRECTION_NAME;
   JString CREATE;
   JString REMOVE;
   JString UPDATE;
   JString DELETE;
   JString delete_;
   JString LOAD;
   JString SAVE;
   JString ADD;
   JString DROP;
   JString INSERT;
   JString VISIT;
   JString START_METHOD_NAME;
   JString END_METHOD_NAME;
   JString GET;
   JString PROCESS;
   JString GET_INSTANCE;
   JString GET_LIST;
   JString RUN;
   JString START_RUNNABLE;
   JString RUNNING;
   JString END_RUNNABLE;
   JString DISABLE;
   JString ENABLE;
   JString SUCCESS;
   JString FAILURE;
   JString NOT_IMPLEMENTED;
   JString UNKNOWN;
   JString ON_EVENT;
   JString IS_VALID;
   JString TOSTRING;
   JString ADD_LISTENER;
   JString REMOVE_LISTENER;
   JString SIZE;

   void jfields_CommonStrings()
   {
    this.EMPTY = JR_lit("Empty");
    this.CREATE_IMAGE = JR_lit("createImage");
    this.PLEASE_WAIT = JR_lit("Please Wait");
    this.PLEASE_WAIT_FOR_SERVER = JR_lit("Please Wait Getting Data From Server...");
    this.PERIODS = JR_lit("...");
    this.LOADING = JR_lit("Loading...");
    this.CONSTRUCTOR = JR_lit("Constructor");
    this.START = JR_lit("Start");
    this.END = JR_lit("End");
    this.EXCEPTION = JR_lit("Exception");
    this.EXCEPTION_LABEL = JR_lit("Exception: ");
    this.CLEANUP = JR_lit("cleanup");
    this.INIT = JR_lit("init");
    this.CLOSE = JR_lit("close");
    this.UP = JR_lit("up");
    this.DOWN = JR_lit("down");
    this.LEFT = JR_lit("left");
    this.RIGHT = JR_lit("right");
    this.DIRECTION_NAME = ((JString *) JR_arrayOfRef(4, this.DOWN, this.LEFT, this.RIGHT, this.UP));
    this.CREATE = JR_lit("Create");
    this.REMOVE = JR_lit("Remove");
    this.UPDATE = JR_lit("Update");
    this.DELETE = JR_lit("Delete");
    this.delete_ = JR_lit("delete");
    this.LOAD = JR_lit("load");
    this.SAVE = JR_lit("save");
    this.ADD = JR_lit("Add");
    this.DROP = JR_lit("Drop");
    this.INSERT = JR_lit("Insert");
    this.VISIT = JR_lit("visit");
    this.START_METHOD_NAME = this.START;
    this.END_METHOD_NAME = JR_lit("end");
    this.GET = JR_lit("get");
    this.PROCESS = JR_lit("process");
    this.GET_INSTANCE = JR_lit("getInstance");
    this.GET_LIST = JR_lit("getList");
    this.RUN = JR_lit("run");
    this.START_RUNNABLE = JR_lit("Start Runnable");
    this.RUNNING = JR_lit("Running");
    this.END_RUNNABLE = JR_lit("End Runnable");
    this.DISABLE = JR_lit("disable");
    this.ENABLE = JR_lit("enable");
    this.SUCCESS = JR_lit("Command Success");
    this.FAILURE = JR_lit("Command Failed");
    this.NOT_IMPLEMENTED = JR_lit("Not Implemented");
    this.UNKNOWN = JR_lit("Unknown");
    this.ON_EVENT = JR_lit("onEvent");
    this.IS_VALID = JR_lit("isValid");
    this.TOSTRING = JR_lit("toString");
    this.ADD_LISTENER = JR_lit("addListener");
    this.REMOVE_LISTENER = JR_lit("removeListener");
    this.SIZE = JR_lit("size");
   }

   CommonStrings jinit_CommonStrings_0()
   {
      jinit_JObject_0();
      jfields_CommonStrings();
      return this;
   }
};

CommonStrings CommonStrings_instance;

void CommonStrings_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   CommonStrings_instance = (CommonStrings { }).jinit_CommonStrings_0();
}

CommonStrings CommonStrings_getInstance()
{
        return (CommonStrings_jclinit(), CommonStrings_instance);
}


