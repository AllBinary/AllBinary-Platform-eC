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
import "AbFile"
import "File"
import "PreLogUtil"

public class FileWrapperUtil : JObject
{
public:

   FileWrapperUtil jinit_FileWrapperUtil_0()
   {
      jinit_JObject_0();
      return this;
   }
};


void FileWrapperUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

AbFile * FileWrapperUtil_wrapFiles(JObject * files)
{
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            AbFile * abFileArray;
            abFileArray = ((AbFile *) JR_newArray(sizeof(AbFile), JR_len(files)));
            { int index; for (index = JR_len(files) - 1; index >= 0; index--) {
                abFileArray[JR_index((void *)(abFileArray), index)] = (AbFile { }).jinit_AbFile_1(((File)(files[JR_index((void *)(files), index)])));
            } }
            { AbFile * jreturnValue = abFileArray; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            PreLogUtil_putSE(JR_lit("Exception Wrapping Files"), JR_lit("FileWrapperUtil"), JR_lit("wrapFiles"), e);
            return ((AbFile *) JR_newArray(sizeof(AbFile), 0));
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
}

AbFile FileWrapperUtil_wrapFile(File file)
{
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            { AbFile jreturnValue = (AbFile { }).jinit_AbFile_1(file); JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            PreLogUtil_putSE(JR_lit("Exception Wrapping File"), JR_lit("FileWrapperUtil"), JR_lit("wrapFile"), e);
            return (AbFile_jclinit(), AbFile_NULL_FILE);
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
}


