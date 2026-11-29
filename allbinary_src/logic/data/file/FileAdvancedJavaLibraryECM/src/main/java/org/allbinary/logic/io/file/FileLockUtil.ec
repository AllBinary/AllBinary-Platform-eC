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
import "LogUtil"
import "BasicArrayListD"
import "BasicArrayList"
import "AbFile"
import "FileLock"
import "AbFileOutputStream"
import "StreamUtil"
import "FileChannel"

public class FileLockUtil : JObject
{
public:
   LogUtil logUtil;

   void jfields_FileLockUtil()
   {
    this.logUtil = LogUtil_getInstance();
   }
   FileLockUtil jinit_FileLockUtil_0()
   {
      jinit_JObject_0();
      jfields_FileLockUtil();
      {
      }
      return this;
   }
   virtual BasicArrayList getAll(BasicArrayList vector, bool isReturnOnFailure)
   {
        BasicArrayList fileLockVector;
        int size;
        fileLockVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        size = vector.size();
        { int index; for (index = 0; index < size; index++) {
            AbFile file;
            FileLock fileLock;
            file = ((AbFile)(vector.get_(index)));
            fileLock = this.getLock_1_AbFile(file);
            if (fileLock != null) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("File Lock Obtained: ")), JR_ofString(file.getAbsolutePath())), this, JR_lit("getAll"));
                fileLockVector.add(fileLock);
            } else if (isReturnOnFailure) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Total Locks Obtained: ")), JR_ofInt(fileLockVector.size())), this, JR_lit("getAll"));
                return fileLockVector;
            }
        } }
        this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Total Locks Obtained: ")), JR_ofInt(fileLockVector.size())), this, JR_lit("getAll"));
        return fileLockVector;
   }
   virtual BasicArrayList getAllPossible(BasicArrayList vector)
   {
        return this.getAll(vector, false);
   }
   virtual BasicArrayList getAllOrNone(BasicArrayList vector)
   {
        BasicArrayList fileLockVector;
        fileLockVector = this.getAll(vector, true);
        if (vector.size() != fileLockVector.size()) {
            return (BasicArrayListD { }).jinit_BasicArrayListD_0();
        } else {
            return fileLockVector;
        }
   }
   virtual FileLock getLock_1_AbFile(AbFile file)
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            { FileLock jreturnValue = this.getLock_1_AbFileOutputStream(AbFileOutputStream_createFromAbFileAppend(file, true)); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(JR_lit("Exception returns null"), this, JR_lit("getLock"), e);
            return null;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual FileLock getLock_1_AbFileOutputStream(AbFileOutputStream fileOutputStream)
   {
      StreamUtil jtemp1;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            FileLock fileLock;
            fileLock = this.getLock_1_FileChannel(fileOutputStream.getChannel());
            { FileLock jreturnValue = fileLock; JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            this.logUtil.put(JR_lit("Exception returns null"), this, JR_lit("getLock"), e);
            return null;
            }
            else jrethrow2 = jcaught2;
            }
            this.logUtil.putF(JR_lit("Finally - Closing FileOutputStream"), this, JR_lit("getLock"));
            jtemp1 = StreamUtil_getInstance();
            jtemp1.close(fileOutputStream);
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual FileLock getLock_1_FileChannel(FileChannel fileChannel)
   {
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            FileLock fileLock;
            fileLock = fileChannel.tryLock();
            { FileLock jreturnValue = fileLock; JR_pop(&jtry3); return jreturnValue; }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            this.logUtil.put(JR_lit("Exception returns null"), this, JR_lit("getLock"), e);
            return null;
            }
            else jrethrow3 = jcaught3;
            }
            this.logUtil.putF(JR_lit("Finally - Closing FileChannel"), this, JR_lit("getLock"));
            fileChannel.close();
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
};

FileLockUtil FileLockUtil_instance;

void FileLockUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   FileLockUtil_instance = (FileLockUtil { }).jinit_FileLockUtil_0();
}

FileLockUtil FileLockUtil_getInstance()
{
        return (FileLockUtil_jclinit(), FileLockUtil_instance);
}


