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
// package org.allbinary.logic.java.jar
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "URL"
import "URLConnection"
import "JarInputStream"
import "JarEntry"
import "IOException"

public class JarUtil : JObject
{
public:
   URL jarURL;
   JarUtil jinit_JarUtil_1(URL jarURL)
   {
      jinit_JObject_0();
      {
        this.jarURL = jarURL;
      }
      return this;
   }
   virtual void show()
   {
        char * cache;
        cache = ((char *) JR_newArray(sizeof(char), 1024));
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            URLConnection conn;
            JarInputStream jis;
            conn = this.jarURL.openConnection();
            jis = (JarInputStream { }).jinit_JarInputStream_1(conn.getInputStream());
            while (true) {
                JarEntry entry;
                entry = jis.getNextJarEntry();
                if (entry != null) {
                    if (!entry.isDirectory()) {
                        int offset;
                        int i;
                        char * tmp;
                        offset = 0;
                        i = 0;
                        while (((i = jis.read((void *)(cache), offset, JR_len(cache) - offset))) != -1) {
                            offset += i;
                            if (offset >= JR_len(cache)) {
                                char * newcache;
                                newcache = ((char *) JR_newArray(sizeof(char), JR_len(cache) + 1024));
                                JR_arraycopy((void *)(cache), 0, (void *)(newcache), 0, JR_len(cache));
                                cache = newcache;
                            }
                        }
                        tmp = ((char *) JR_newArray(sizeof(char), offset));
                        JR_arraycopy((void *)(cache), 0, (void *)(tmp), 0, offset);
                        JR_println(JR_ofString(entry.getName()));
                    }
                } else {
                    break;
                }
            }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(IOException))) {
            IOException ex = (IOException)jcaught1;
            JR_eprintln(JR_ofObject(ex));
            ex.printStackTrace();
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};


void JarUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

void JarUtil_main_(JString * args)
{
      JarUtil jtemp1;
        jtemp1 = (JarUtil { }).jinit_JarUtil_1((URL { }).jinit_URL_1(JR_lit("file:///G:/mnt/bc/mydev/working/j2me/MiniSpaceWars/MiniSpaceWars/dist/MiniSpaceWars.jar")));
        jtemp1.show();
}


