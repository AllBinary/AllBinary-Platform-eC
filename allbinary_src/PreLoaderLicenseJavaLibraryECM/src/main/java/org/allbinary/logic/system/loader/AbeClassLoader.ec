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
// package org.allbinary.logic.system.loader
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "AbCryptUtil"
import "StdUtil"
import "Map"
import "AbPathData"
import "URLGLOBALS"
import "LogBuffer"
import "LogFactory"
import "NoClassDefFoundError"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "FileInputStream"
import "StringUtil"
import "StreamUtil"
import "IOException"

public class AbeClassLoader : ClassLoader
{
public:
   LogUtil logUtil;
   AbCryptUtil abCryptUtil;
   JString LOAD_CLASS;
   JString ENCRYPTED_EXTENSION;
   JString key;

   void jfields_AbeClassLoader()
   {
      AbPathData jtemp2;
    this.logUtil = LogUtil_getInstance();
    this.abCryptUtil = AbCryptUtil_getInstance();
    this.LOAD_CLASS = JR_lit("loadClass");
    jtemp2 = AbPathData_getInstance();
    this.ENCRYPTED_EXTENSION = JR_concat(JR_ofString(jtemp2.EXTENSION_SEP), JR_ofString(JR_lit("abc")));
   }
   AbeClassLoader jinit_AbeClassLoader_2(ClassLoader parent, JString key)
   {
      {
        jinit_ClassLoader_1(parent);
        jfields_AbeClassLoader();
        this.key = key;
        AbeClassLoader_PATH = JR_concat(JR_ofString(URLGLOBALS_getWebappPath()), JR_ofString(JR_lit("WEB-INF/classes/")));
      }
      return this;
   }
   virtual JClass findLoadedClass1(JString name)
   {
        return ((JClass)(((JObject)((void * (*)(void *, int))JR_method((AbeClassLoader_jclinit(), AbeClassLoader_classes), "get_"))((AbeClassLoader_jclinit(), AbeClassLoader_classes), name))));
   }
   virtual JClass loadClass_1(JString name)
   {
        return this.loadClass_2(name, false);
   }
   virtual JClass loadClass_2(JString name, bool resolve)
   {
      LogConfigTypeFactory jtemp3;
        JString loadedWith;
        LogBuffer logBuffer;
        loadedWith = JR_lit("findLoadedClass1");
        logBuffer = (LogBuffer { }).jinit_LogBuffer_0();
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JClass myClass;
            myClass = this.findLoadedClass1(name);
            if (myClass == null) {
                char * classBytes;
                {
                    JR_Frame jtry2;
                    Throwable jrethrow2 = null;
                    JR_push(&jtry2);
                    if (setjmp(jtry2.buf) == 0) {
                    JClass normalClass;
                    loadedWith = JR_lit("super.loadClass");
                    normalClass = ClassLoader::loadClass(name, resolve);
                    if (normalClass != null) {
                        { JClass jreturnValue = normalClass; JR_pop(&jtry1); return jreturnValue; }
                    }
                    JR_pop(&jtry2);
                    } else {
                    Throwable jcaught2 = jtry2.exception;
                    if (JR_isA(jcaught2, class(ClassNotFoundException))) {
                    ClassNotFoundException e = (ClassNotFoundException)jcaught2;
                    logBuffer.add(LogFactory_getInstance4(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Failed to Load Class: ")), JR_ofString(name))), JR_ofString(JR_lit("\nwith: ")))), JR_ofString(loadedWith)), this, this.LOAD_CLASS, e));
                    }
                    else if (JR_isA(jcaught2, class(Exception))) {
                    Exception e = (Exception)jcaught2;
                    logBuffer.add(LogFactory_getInstance4(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Failed to Load Class: ")), JR_ofString(name))), JR_ofString(JR_lit("\nwith: ")))), JR_ofString(loadedWith)), this, this.LOAD_CLASS, e));
                    }
                    else if (JR_isA(jcaught2, class(NoClassDefFoundError))) {
                    NoClassDefFoundError e = (NoClassDefFoundError)jcaught2;
                    logBuffer.add(LogFactory_getInstanceF(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("NoClassDefFoundError Failed Loaded Class: ")), JR_ofString(name))), JR_ofString(JR_lit("\nwith: ")))), JR_ofString(loadedWith)), this, this.LOAD_CLASS));
                    }
                    else jrethrow2 = jcaught2;
                    }
                    if (jrethrow2 != null) JR_throw(jrethrow2);
                }
                classBytes = this.loadClassBytesFromFile(name);
                if (classBytes == null) {
                    JR_throw((ClassNotFoundException { }).jinit_ClassNotFoundException_1(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("My Bytes not loaded for: ")), JR_ofString(name))), JR_ofString(JR_lit("\nwith: ")))), JR_ofString(JR_lit("loadClassBytes")))));
                }
                myClass = this.defineClass(name, (void *)(classBytes), 0, JR_len(classBytes));
                if (myClass == null) {
                    JR_throw((ClassNotFoundException { }).jinit_ClassNotFoundException_1(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("My Class Not Defineable for: ")), JR_ofString(name))), JR_ofString(JR_lit("\nwith: ")))), JR_ofString(JR_lit("loadClassBytes")))));
                }
                ((JObject)((void * (*)(void *, void *, void *))JR_method((AbeClassLoader_jclinit(), AbeClassLoader_classes), "put"))((AbeClassLoader_jclinit(), AbeClassLoader_classes), name, myClass));
            } else {
                logBuffer.add(LogFactory_getInstanceF(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Already Loaded: ")), JR_ofString(name))), JR_ofString(JR_lit("\nwith: ")))), JR_ofString(loadedWith)), this, this.LOAD_CLASS));
            }
            this.resolveClass(myClass);
            { JClass jreturnValue = myClass; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.LOADERERROR)) {
                logBuffer.logAll();
                this.logUtil.put(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Failure loading: ")), JR_ofString(name))), JR_ofString(JR_lit("\nwith: ")))), JR_ofString(loadedWith)), this, this.LOAD_CLASS, e);
            }
            return null;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   char * loadClassBytesFromFile(JString name)
   {
      StringUtil jtemp4;
      AbPathData jtemp5;
      LogConfigTypeFactory jtemp6;
      StreamUtil jtemp7;
      LogConfigTypeFactory jtemp8;
      LogConfigTypeFactory jtemp9;
        FileInputStream in;
        JString cname;
        in = null;
        jtemp4 = StringUtil_getInstance();
        cname = jtemp4.EMPTY_STRING;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            char * decrypted;
            jtemp5 = AbPathData_getInstance();
            cname = JR_concat(JR_ofString(JR_concat(JR_ofString(AbeClassLoader_PATH), JR_ofString(name.replaceChar(((uint16) '.'), jtemp5.SEPARATORCHAR)))), JR_ofString(this.ENCRYPTED_EXTENSION));
            in = (FileInputStream { }).jinit_FileInputStream_1(cname);
            decrypted = this.abCryptUtil.decrypt(in, this.key);
            { char * jreturnValue = decrypted; JR_pop(&jtry3); return jreturnValue; }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(IOException))) {
            IOException e = (IOException)jcaught3;
            jtemp6 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp6.LOADERERROR)) {
                this.logUtil.put(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("(Before LogBuffer Output) Failure loading Encrypted: ")), JR_ofString(name))), JR_ofString(JR_lit(" File: ")))), JR_ofString(cname)), JR_lit("AbeClassLoader"), JR_lit("loadClassBytes"), e);
            }
            jtemp7 = StreamUtil_getInstance();
            jtemp7.close(in);
            }
            else if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            JString loadedWith;
            loadedWith = JR_lit("loadClassBytes");
            jtemp8 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp8.LOADERERROR)) {
                this.logUtil.put(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("(Before LogBuffer Output) Failed to Loaded Class: ")), JR_ofString(name))), JR_ofString(JR_lit(" File: ")))), JR_ofString(cname))), JR_ofString(JR_lit("\nwith: ")))), JR_ofString(loadedWith)), this, JR_lit("loadClassBytes"), e);
            }
            }
            else if (JR_isA(jcaught3, class(NoClassDefFoundError))) {
            NoClassDefFoundError e = (NoClassDefFoundError)jcaught3;
            JString loadedWith;
            loadedWith = JR_lit("loadClassBytes");
            jtemp9 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp9.LOADERERROR)) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("(Before LogBuffer Output) NoClassDefFoundError Failed Loaded Class: ")), JR_ofString(name))), JR_ofString(JR_lit(" File: ")))), JR_ofString(cname))), JR_ofString(JR_lit("\nwith: ")))), JR_ofString(loadedWith)), this, JR_lit("loadClassBytes"));
            }
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
        return null;
   }
   virtual JClass oldLoadClass(JString name, bool resolve)
   {
      LogConfigTypeFactory jtemp10;
      LogConfigTypeFactory jtemp11;
      LogConfigTypeFactory jtemp12;
      LogConfigTypeFactory jtemp13;
      LogConfigTypeFactory jtemp14;
        JString loadedWith;
        loadedWith = JR_lit("findLoadedClass1");
        {
            JR_Frame jtry4;
            Throwable jrethrow4 = null;
            JR_push(&jtry4);
            if (setjmp(jtry4.buf) == 0) {
            JClass myClass;
            myClass = this.findLoadedClass1(name);
            if (myClass == null) {
                char * classBytes;
                {
                    JR_Frame jtry5;
                    Throwable jrethrow5 = null;
                    JR_push(&jtry5);
                    if (setjmp(jtry5.buf) == 0) {
                    JClass normalClass;
                    loadedWith = JR_lit("super.loadClass");
                    normalClass = ClassLoader::loadClass(name, resolve);
                    if (normalClass != null) {
                        { JClass jreturnValue = normalClass; JR_pop(&jtry4); return jreturnValue; }
                    }
                    JR_pop(&jtry5);
                    } else {
                    Throwable jcaught5 = jtry5.exception;
                    if (JR_isA(jcaught5, class(ClassNotFoundException))) {
                    ClassNotFoundException e = (ClassNotFoundException)jcaught5;
                    jtemp11 = LogConfigTypeFactory_getInstance();
                    if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp11.LOADER)) {
                        this.logUtil.putF(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Failed Loaded Class: ")), JR_ofString(name))), JR_ofString(JR_lit(" with: ")))), JR_ofString(loadedWith)), this, this.LOAD_CLASS);
                    }
                    }
                    else if (JR_isA(jcaught5, class(Exception))) {
                    Exception e = (Exception)jcaught5;
                    jtemp12 = LogConfigTypeFactory_getInstance();
                    if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp12.LOADER)) {
                        this.logUtil.putF(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Failed Loaded Class: ")), JR_ofString(name))), JR_ofString(JR_lit(" with: ")))), JR_ofString(loadedWith)), this, this.LOAD_CLASS);
                    }
                    }
                    else if (JR_isA(jcaught5, class(NoClassDefFoundError))) {
                    NoClassDefFoundError e = (NoClassDefFoundError)jcaught5;
                    jtemp13 = LogConfigTypeFactory_getInstance();
                    if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp13.LOADER)) {
                        this.logUtil.putF(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Failed Loaded Class: ")), JR_ofString(name))), JR_ofString(JR_lit(" with: ")))), JR_ofString(loadedWith)), this, this.LOAD_CLASS);
                    }
                    }
                    else jrethrow5 = jcaught5;
                    }
                    if (jrethrow5 != null) JR_throw(jrethrow5);
                }
                loadedWith = JR_lit("loadClassBytes");
                classBytes = this.loadClassBytesFromFile(name);
                if (classBytes == null) {
                    JR_throw((ClassNotFoundException { }).jinit_ClassNotFoundException_1(JR_concat(JR_ofString(JR_lit("Bytes not loaded for: ")), JR_ofString(name))));
                }
                myClass = this.defineClass(name, (void *)(classBytes), 0, JR_len(classBytes));
                if (myClass == null) {
                    JR_throw((ClassNotFoundException { }).jinit_ClassNotFoundException_1(JR_concat(JR_ofString(JR_lit("Class Not Defineable for: ")), JR_ofString(name))));
                }
                ((JObject)((void * (*)(void *, void *, void *))JR_method((AbeClassLoader_jclinit(), AbeClassLoader_classes), "put"))((AbeClassLoader_jclinit(), AbeClassLoader_classes), name, myClass));
            } else {
                jtemp10 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp10.LOADER)) {
                    this.logUtil.putF(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Already Loaded: ")), JR_ofString(name))), JR_ofString(JR_lit(" with: ")))), JR_ofString(loadedWith)), this, this.LOAD_CLASS);
                }
            }
            this.resolveClass(myClass);
            { JClass jreturnValue = myClass; JR_pop(&jtry4); return jreturnValue; }
            JR_pop(&jtry4);
            } else {
            Throwable jcaught4 = jtry4.exception;
            if (JR_isA(jcaught4, class(Exception))) {
            Exception e = (Exception)jcaught4;
            jtemp14 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp14.LOADERERROR)) {
                this.logUtil.put(JR_concat(JR_ofString(JR_lit("Failure loading: ")), JR_ofString(name)), JR_lit("AbeClassLoader"), this.LOAD_CLASS, e);
            }
            return null;
            }
            else jrethrow4 = jcaught4;
            }
            if (jrethrow4 != null) JR_throw(jrethrow4);
        }
   }
};

JObject AbeClassLoader_classes;
JString AbeClassLoader_PATH;

void AbeClassLoader_jclinit()
{
   static bool jdone = false;
      StdUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = StdUtil_getInstance();
    
   AbeClassLoader_classes = jtemp1.createHashMap();
}


