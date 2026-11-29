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
// package org.allbinary.logic.io
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AbFileOutputStream"
import "AbDataOutputStream"
import "AbFile"
import "FileStreamFactory"

public class DataOutputStreamFactory : JObject
{
public:

   DataOutputStreamFactory jinit_DataOutputStreamFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual AbDataOutputStream getInstanceForAbFile(AbFile file)
   {
        AbFileOutputStream idFileOutputStream;
        AbDataOutputStream idOutData;
        idFileOutputStream = AbFileOutputStream_createFromAbFile(file);
        idOutData = (AbDataOutputStream { }).jinit_AbDataOutputStream_1(idFileOutputStream);
        return idOutData;
   }
   virtual AbDataOutputStream getInstance2(JString filePath, JString fileName)
   {
        FileStreamFactory fileStreamFactory;
        AbFileOutputStream fileOutputStream;
        AbDataOutputStream idOutData;
        fileStreamFactory = FileStreamFactory_getInstance();
        fileOutputStream = fileStreamFactory.getFileOutputStreamInstance(filePath, fileName);
        idOutData = (AbDataOutputStream { }).jinit_AbDataOutputStream_1(fileOutputStream);
        return idOutData;
   }
};

DataOutputStreamFactory DataOutputStreamFactory_instance;

void DataOutputStreamFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   DataOutputStreamFactory_instance = (DataOutputStreamFactory { }).jinit_DataOutputStreamFactory_0();
}

DataOutputStreamFactory DataOutputStreamFactory_getInstance()
{
        return (DataOutputStreamFactory_jclinit(), DataOutputStreamFactory_instance);
}


