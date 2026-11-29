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
// package org.allbinary.logic.system.hardware.components.linux
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CpuInterface"
import "HardwareComponentInterface"
import "LogUtil"
import "CommonStrings"
import "HashMap"
import "LineNumberReader"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "StringMaker"
import "FileReader"
import "StdUtil"
import "SubDirectory"
import "AbFile"
import "FilePathData"
import "BasicArrayList"
import "CpuInfo"
import "CommonLabels"
import "CommonSeps"

public class Cpu : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   JString CPUFILE;
   HashMap cpuHashMap;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "CpuInterface") || !strcmp(jname, "HardwareComponentInterface") || JObject::jimplements(jname);
   }

   void jfields_Cpu()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.CPUFILE = JR_lit("/proc/cpuinfo");
   }
   Cpu jinit_Cpu_1(JString filePath)
   {
      jinit_JObject_0();
      jfields_Cpu();
      {
        this.init_1(filePath);
      }
      return this;
   }
   Cpu jinit_Cpu_0()
   {
      jinit_JObject_0();
      jfields_Cpu();
      {
        this.init_1(this.CPUFILE);
      }
      return this;
   }
   void init_1(JString filePath)
   {
      LogConfigTypeFactory jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
        LineNumberReader lineNumberReader;
        lineNumberReader = null;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            this.init_2(lineNumberReader, filePath);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp1 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.OS)) {
                jtemp4 = (StringMaker { }).jinit_StringMaker_0();
                jtemp3 = jtemp4.append(JR_lit("Cpu Data: "));
                jtemp2 = jtemp3.append(this.toString());
                this.logUtil.put(jtemp2.toString(), this, this.commonStrings.CONSTRUCTOR, e);
            }
            JR_throw(e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   void init_2(LineNumberReader lineNumberReader, JString filePath)
   {
      StdUtil jtemp5;
      SubDirectory jtemp6;
      FilePathData jtemp7;
      LogConfigTypeFactory jtemp8;
      StringMaker jtemp9;
      StringMaker jtemp10;
      StringMaker jtemp11;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            FileReader fileReader;
            fileReader = (FileReader { }).jinit_FileReader_1(filePath);
            lineNumberReader = (LineNumberReader { }).jinit_LineNumberReader_1(fileReader);
            jtemp5 = StdUtil_getInstance();
            this.cpuHashMap = jtemp5.createHashMap();
            if (lineNumberReader == null) {
                BasicArrayList fileVector;
                jtemp7 = FilePathData_getInstance();
                jtemp6 = SubDirectory_getInstance();
                fileVector = jtemp6.search_2_StringAbFile(filePath, AbFile_createAbFile(jtemp7.PATH_START));
                jtemp8 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp8.OS)) {
                    jtemp11 = (StringMaker { }).jinit_StringMaker_0();
                    jtemp10 = jtemp11.append(JR_lit("Cpu File BasicArrayList Size: "));
                    jtemp9 = jtemp10.appendint(fileVector.size());
                    this.logUtil.putF(jtemp9.toString(), this, this.commonStrings.CONSTRUCTOR);
                }
                if (!fileVector.isEmpty()) {
                    AbFile file;
                    file = ((AbFile)(fileVector.get_(0)));
                    lineNumberReader = (LineNumberReader { }).jinit_LineNumberReader_1((FileReader { }).jinit_FileReader_1(file.getPath()));
                }
            }
            if (lineNumberReader != null) {
                JString nextLine;
                nextLine = lineNumberReader.readLine();
                while (nextLine != null) {
                    int index;
                    index = nextLine.indexOfChar_1(((uint16) ':'));
                    if (index >= 0) {
                        JString key;
                        int valueIndex;
                        JString value;
                        key = nextLine.substring_2(0, index);
                        valueIndex = index + 1;
                        value = nextLine.substring_2(valueIndex, nextLine.length());
                        if (key.indexOf_1((CpuInfo_jclinit(), CpuInfo_PROCESSOR).toString()) >= 0) {
                            this.cpuHashMap.put((CpuInfo_jclinit(), CpuInfo_PROCESSOR), value);
                        }
                        if (key.indexOf_1((CpuInfo_jclinit(), CpuInfo_VENDORID).toString()) >= 0) {
                            this.cpuHashMap.put((CpuInfo_jclinit(), CpuInfo_VENDORID), value);
                        }
                        if (key.indexOf_1((CpuInfo_jclinit(), CpuInfo_CPUFAMILY).toString()) >= 0) {
                            this.cpuHashMap.put((CpuInfo_jclinit(), CpuInfo_CPUFAMILY), value);
                        }
                        if (key.indexOf_1((CpuInfo_jclinit(), CpuInfo_MODEL).toString()) >= 0) {
                            this.cpuHashMap.put((CpuInfo_jclinit(), CpuInfo_MODEL), value);
                        }
                        if (key.indexOf_1((CpuInfo_jclinit(), CpuInfo_MODELNAME).toString()) >= 0) {
                            this.cpuHashMap.put((CpuInfo_jclinit(), CpuInfo_MODELNAME), value);
                        }
                        if (key.indexOf_1((CpuInfo_jclinit(), CpuInfo_STEPPING).toString()) >= 0) {
                            this.cpuHashMap.put((CpuInfo_jclinit(), CpuInfo_STEPPING), value);
                        }
                        if (key.indexOf_1((CpuInfo_jclinit(), CpuInfo_CPUMHZ).toString()) >= 0) {
                            this.cpuHashMap.put((CpuInfo_jclinit(), CpuInfo_CPUMHZ), value);
                        }
                        if (key.indexOf_1((CpuInfo_jclinit(), CpuInfo_CACHESIZE).toString()) >= 0) {
                            this.cpuHashMap.put((CpuInfo_jclinit(), CpuInfo_CACHESIZE), value);
                        }
                    }
                    nextLine = lineNumberReader.readLine();
                }
            }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            jrethrow2 = jcaught2;
            }
            if (lineNumberReader != null) {
                lineNumberReader.close();
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual JString getProcessor()
   {
        return ((JString)(this.cpuHashMap.get_((CpuInfo_jclinit(), CpuInfo_PROCESSOR))));
   }
   virtual JString getVendorId()
   {
        return ((JString)(this.cpuHashMap.get_((CpuInfo_jclinit(), CpuInfo_VENDORID))));
   }
   virtual JString getCpuFamily()
   {
        return ((JString)(this.cpuHashMap.get_((CpuInfo_jclinit(), CpuInfo_CPUFAMILY))));
   }
   virtual JString getModel()
   {
        return ((JString)(this.cpuHashMap.get_((CpuInfo_jclinit(), CpuInfo_MODEL))));
   }
   virtual JString getModelName()
   {
        return ((JString)(this.cpuHashMap.get_((CpuInfo_jclinit(), CpuInfo_MODELNAME))));
   }
   virtual JString getStepping()
   {
        return ((JString)(this.cpuHashMap.get_((CpuInfo_jclinit(), CpuInfo_STEPPING))));
   }
   virtual JString getCpuSpeed()
   {
        return ((JString)(this.cpuHashMap.get_((CpuInfo_jclinit(), CpuInfo_CPUMHZ))));
   }
   virtual JString getCacheSize()
   {
        return ((JString)(this.cpuHashMap.get_((CpuInfo_jclinit(), CpuInfo_CACHESIZE))));
   }
   virtual bool compareTo(JObject cpuInterface)
   {
        return true;
   }
   virtual bool compareTo(JObject componentInterface)
   {
        return true;
   }
   virtual JString toString()
   {
      StringMaker jtemp12;
      StringMaker jtemp13;
      StringMaker jtemp14;
      StringMaker jtemp15;
      StringMaker jtemp16;
      StringMaker jtemp17;
      StringMaker jtemp18;
      StringMaker jtemp19;
      StringMaker jtemp20;
      StringMaker jtemp21;
      StringMaker jtemp22;
      StringMaker jtemp23;
      StringMaker jtemp24;
      StringMaker jtemp25;
      StringMaker jtemp26;
      StringMaker jtemp27;
        CommonLabels commonLabels;
        CommonSeps commonSeps;
        StringMaker stringMaker;
        commonLabels = CommonLabels_getInstance();
        commonSeps = CommonSeps_getInstance();
        stringMaker = (StringMaker { }).jinit_StringMaker_0();
        jtemp13 = stringMaker.append((CpuInfo_jclinit(), CpuInfo_PROCESSOR).toString());
        jtemp12 = jtemp13.append(commonLabels.COLON_SEP);
        jtemp12.append(this.getProcessor());
        stringMaker.append(commonSeps.NEW_LINE);
        jtemp15 = stringMaker.append((CpuInfo_jclinit(), CpuInfo_VENDORID).toString());
        jtemp14 = jtemp15.append(commonLabels.COLON_SEP);
        jtemp14.append(this.getVendorId());
        stringMaker.append(commonSeps.NEW_LINE);
        jtemp17 = stringMaker.append((CpuInfo_jclinit(), CpuInfo_CPUFAMILY).toString());
        jtemp16 = jtemp17.append(commonLabels.COLON_SEP);
        jtemp16.append(this.getCpuFamily());
        stringMaker.append(commonSeps.NEW_LINE);
        jtemp19 = stringMaker.append((CpuInfo_jclinit(), CpuInfo_MODEL).toString());
        jtemp18 = jtemp19.append(commonLabels.COLON_SEP);
        jtemp18.append(this.getModel());
        stringMaker.append(commonSeps.NEW_LINE);
        jtemp21 = stringMaker.append((CpuInfo_jclinit(), CpuInfo_MODELNAME).toString());
        jtemp20 = jtemp21.append(commonLabels.COLON_SEP);
        jtemp20.append(this.getModelName());
        stringMaker.append(commonSeps.NEW_LINE);
        jtemp23 = stringMaker.append((CpuInfo_jclinit(), CpuInfo_STEPPING).toString());
        jtemp22 = jtemp23.append(commonLabels.COLON_SEP);
        jtemp22.append(this.getStepping());
        stringMaker.append(commonSeps.NEW_LINE);
        jtemp25 = stringMaker.append((CpuInfo_jclinit(), CpuInfo_CPUMHZ).toString());
        jtemp24 = jtemp25.append(commonLabels.COLON_SEP);
        jtemp24.append(this.getCpuSpeed());
        stringMaker.append(commonSeps.NEW_LINE);
        jtemp27 = stringMaker.append((CpuInfo_jclinit(), CpuInfo_CACHESIZE).toString());
        jtemp26 = jtemp27.append(commonLabels.COLON_SEP);
        jtemp26.append(this.getCacheSize());
        return stringMaker.toString();
   }
};


void Cpu_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


