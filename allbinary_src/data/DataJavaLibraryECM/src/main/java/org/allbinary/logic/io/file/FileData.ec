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
// package org.allbinary.logic.io.file
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class FileData : JObject
{
public:
   JString NAME;
   JString ISFILE;
   JString ISDIRECTORY;
   JString ISHIDDEN;
   JString ISABSOLUTE;
   JString ROOT_NAME;
   JString PATH;
   JString ABSOLUTE_PATH;
   JString CANONICAL_PATH;
   JString PARENT;
   int MINLEN;
   int MAXLEN;
   int MAXIMAGEFILESIZE;
   int MINIMAGEFILESIZE;
   int MAXDOWNLOADABLEFILESIZE;
   int MINDOWNLOADABLEFILESIZE;

   void jfields_FileData()
   {
    this.NAME = JR_lit("FILE_NAME");
    this.ISFILE = JR_lit("FILE_ISFILE");
    this.ISDIRECTORY = JR_lit("FILE_ISDIRECTORY");
    this.ISHIDDEN = JR_lit("FILE_ISHIDDEN");
    this.ISABSOLUTE = JR_lit("FILE_ISABSOLUTE");
    this.ROOT_NAME = JR_lit("FILE_ROOT_NAME");
    this.PATH = JR_lit("FILE_PATH");
    this.ABSOLUTE_PATH = JR_lit("FILE_ABSOLUTE_PATH");
    this.CANONICAL_PATH = JR_lit("FILE_CANONICAL_PATH");
    this.PARENT = JR_lit("FILE_PARENT");
    this.MINLEN = 1;
    this.MAXLEN = 120;
    this.MAXIMAGEFILESIZE = 1048576;
    this.MINIMAGEFILESIZE = 32;
    this.MAXDOWNLOADABLEFILESIZE = 1048576 * 20;
    this.MINDOWNLOADABLEFILESIZE = 1;
   }
   FileData jinit_FileData_0()
   {
      jinit_JObject_0();
      jfields_FileData();
      {
      }
      return this;
   }
};

FileData FileData_instance;

void FileData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   FileData_instance = (FileData { }).jinit_FileData_0();
}

FileData FileData_getInstance()
{
        return (FileData_jclinit(), FileData_instance);
}


