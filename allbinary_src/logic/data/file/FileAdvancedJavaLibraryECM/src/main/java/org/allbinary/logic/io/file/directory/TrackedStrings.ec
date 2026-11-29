/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2026 AllBinary 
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
// package org.allbinary.logic.io.file.directory
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class TrackedStrings : JObject
{
public:
   JString TARGET_PATH_WINDOWS;
   JString TARGET_PATH_UNIX;
   JString HTML_TEMP;
   JString APPLICATION;
   JString APP;
   JString GIT_COMMAND;
   JString CHANGE_DIRECTORY_OPTION;
   JString LIST_FILES_COMMAND;
   JString ERROR_UNMATCH_OPTION;
   JString PATHSPEC_SEPARATOR;
   JString SEP_BY_NULL_CHAR_INSTEAD_OF_NEW_LINE;

   void jfields_TrackedStrings()
   {
    this.TARGET_PATH_WINDOWS = JR_lit("\\target\\");
    this.TARGET_PATH_UNIX = JR_lit("/target/");
    this.HTML_TEMP = JR_lit("HTMLTemp");
    this.APPLICATION = JR_lit("Application");
    this.APP = JR_lit("\\app");
    this.GIT_COMMAND = JR_lit("git");
    this.CHANGE_DIRECTORY_OPTION = JR_lit("-C");
    this.LIST_FILES_COMMAND = JR_lit("ls-files");
    this.ERROR_UNMATCH_OPTION = JR_lit("--error-unmatch");
    this.PATHSPEC_SEPARATOR = JR_lit("--");
    this.SEP_BY_NULL_CHAR_INSTEAD_OF_NEW_LINE = JR_lit("-z");
   }

   TrackedStrings jinit_TrackedStrings_0()
   {
      jinit_JObject_0();
      jfields_TrackedStrings();
      return this;
   }
};

TrackedStrings TrackedStrings_instance;

void TrackedStrings_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   TrackedStrings_instance = (TrackedStrings { }).jinit_TrackedStrings_0();
}

TrackedStrings TrackedStrings_getInstance()
{
        return (TrackedStrings_jclinit(), TrackedStrings_instance);
}


