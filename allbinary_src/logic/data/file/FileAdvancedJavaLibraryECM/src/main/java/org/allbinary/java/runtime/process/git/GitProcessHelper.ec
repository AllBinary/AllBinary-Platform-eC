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
// package org.allbinary.java.runtime.process.git
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "TrackedStrings"
import "LogUtil"
import "CommonStrings"
import "List"
import "IOException"
import "ProcessBuilder"
import "Process"
import "StringMaker"
import "ArrayList"
import "StandardCharsets"
import "AbFileNativeUtil"
import "File"
import "AbFile"

//Do not use this instead just skip target, build, Application paths.
public class GitProcessHelper : JObject
{
public:
   TrackedStrings trackedStrings;

   void jfields_GitProcessHelper()
   {
    this.trackedStrings = TrackedStrings_getInstance();
   }
   GitProcessHelper jinit_GitProcessHelper_0()
   {
      jinit_JObject_0();
      jfields_GitProcessHelper();
      {
        LogUtil logUtil;
        CommonStrings commonStrings;
        JString THIS_IS_SLOW;
        logUtil = LogUtil_getInstance();
        commonStrings = CommonStrings_getInstance();
        THIS_IS_SLOW = JR_lit("This is slow consider path exclusion instead");
        logUtil.putF(THIS_IS_SLOW, this, commonStrings.CONSTRUCTOR);
      }
      return this;
   }
   virtual List trackedFiles_2(JString rootAsString, JString pathspec)
   {
        return this.trackedFiles_3(rootAsString, pathspec, JR_lit(".java"));
   }
   virtual List trackedFiles_3(JString rootAsString, JString pathspec, JString suffix)
   {
      ProcessBuilder jtemp2;
      StringMaker jtemp4;
      StringMaker jtemp5;
      StringMaker jtemp6;
      StringMaker jtemp7;
      StringMaker jtemp8;
        Process process;
        char * output;
        int exitCode;
        List files;
        int start;
        JString relativePath;
        jtemp2 = (ProcessBuilder { }).jinit_ProcessBuilder_7(this.trackedStrings.GIT_COMMAND, this.trackedStrings.CHANGE_DIRECTORY_OPTION, rootAsString, this.trackedStrings.LIST_FILES_COMMAND, this.trackedStrings.SEP_BY_NULL_CHAR_INSTEAD_OF_NEW_LINE, this.trackedStrings.PATHSPEC_SEPARATOR, pathspec);
        
        process = jtemp2.redirectError(ProcessBuilder_Redirect.INHERIT).start();
        
        output = process.getInputStream().readAllBytes();
        exitCode = process.waitFor();
        if (exitCode != 0) {
            jtemp8 = (StringMaker { }).jinit_StringMaker_0();
            jtemp7 = jtemp8.append(JR_lit("git ls-files failed for "));
            jtemp6 = jtemp7.append(rootAsString);
            jtemp5 = jtemp6.append(JR_lit(" with exit code "));
            jtemp4 = jtemp5.appendint(exitCode);
            JR_throw((IllegalStateException { }).jinit_IllegalStateException_1(jtemp4.toString()));
        }
        files = (ArrayList { }).jinit_ArrayList_0();
        start = 0;
        relativePath = null;
        { int index; for (index = 0; index < JR_len(output); index++) {
            if (((int) output[index]) == 0) {
                relativePath = JString_fromChars((void *)(output), start, index - start, StandardCharsets_UTF_8);
                if (relativePath.endsWith(suffix)) {
                    files.add_1(relativePath);
                }
                start = index + 1;
            }
        } }
        return files;
   }
   virtual bool isTracked(AbFile file)
   {
      ProcessBuilder jtemp10;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            File nativeFile;
            File parentFile;
            Process process;
            nativeFile = AbFileNativeUtil_get_(file);
            parentFile = nativeFile.getParentFile();
            jtemp10 = (ProcessBuilder { }).jinit_ProcessBuilder_7(this.trackedStrings.GIT_COMMAND, this.trackedStrings.CHANGE_DIRECTORY_OPTION, parentFile.getPath(), this.trackedStrings.LIST_FILES_COMMAND, this.trackedStrings.ERROR_UNMATCH_OPTION, this.trackedStrings.PATHSPEC_SEPARATOR, nativeFile.getName());
            
            process = jtemp10.redirectErrorStream(true).start();
            
            process.getInputStream().readAllBytes();
            { bool jreturnValue = process.waitFor() == 0; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            return false;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};

GitProcessHelper GitProcessHelper_instance;

void GitProcessHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   GitProcessHelper_instance = (GitProcessHelper { }).jinit_GitProcessHelper_0();
}

GitProcessHelper GitProcessHelper_getInstance()
{
        return (GitProcessHelper_jclinit(), GitProcessHelper_instance);
}


