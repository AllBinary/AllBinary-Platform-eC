// Generated Code Do Not Modify
// package org.allbinary.util
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ArrayUtil"
import "StringMaker"
import "CommonLabels"
import "BasicArrayListS"
import "CommonSeps"

//This is a very fast and simple resizable list.
public class BasicArrayList : JObject
{
public:
   ArrayUtil arrayUtil;
   JObject * objectArray;
   int currentIndex;

   void jfields_BasicArrayList()
   {
    this.arrayUtil = ArrayUtil_getInstance();
    this.currentIndex = 0;
   }
   BasicArrayList jinit_BasicArrayList_1(JObject * objectArray)
   {
      jinit_JObject_0();
      jfields_BasicArrayList();
      {
        this.objectArray = objectArray;
      }
      return this;
   }
   virtual void addAt(int index, JObject element)
   {
      CommonLabels jtemp1;
        if (index > this.currentIndex || index < 0) {
            StringMaker stringBuffer;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            jtemp1 = CommonLabels_getInstance();
            stringBuffer.append(jtemp1.INDEX_LABEL);
            stringBuffer.appendint(index);
            stringBuffer.append((BasicArrayList_jclinit(), BasicArrayList_SIZE));
            stringBuffer.appendint(this.currentIndex);
            JR_throw((IndexOutOfBoundsException { }).jinit_IndexOutOfBoundsException_1(stringBuffer.toString()));
        }
        this.ensureCapacity(this.currentIndex + 1);
        JR_arraycopy((void *)(this.objectArray), index, (void *)(this.objectArray), index + 1, this.currentIndex - index);
        this.objectArray[JR_index((void *)(this.objectArray), index)] = element;
        this.currentIndex++;
   }
   virtual bool add(JObject anyType)
   {
      int jtemp2;
        this.ensureCapacity(this.currentIndex + 1);
        jtemp2 = this.currentIndex; this.currentIndex++;
        this.objectArray[JR_index((void *)(this.objectArray), jtemp2)] = anyType;
        return true;
   }
   virtual JObject removeAt(int index)
   {
      CommonLabels jtemp3;
      int jtemp4;
        JObject oldValue;
        int numMoved;
        if (index >= this.currentIndex) {
            StringMaker stringBuffer;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            jtemp3 = CommonLabels_getInstance();
            stringBuffer.append(jtemp3.INDEX_LABEL);
            stringBuffer.appendint(index);
            stringBuffer.append((BasicArrayList_jclinit(), BasicArrayList_SIZE));
            stringBuffer.appendint(this.currentIndex);
            JR_throw((IndexOutOfBoundsException { }).jinit_IndexOutOfBoundsException_1(stringBuffer.toString()));
        }
        oldValue = this.objectArray[JR_index((void *)(this.objectArray), index)];
        numMoved = this.currentIndex - index - 1;
        if (numMoved > 0) {
            JR_arraycopy((void *)(this.objectArray), index + 1, (void *)(this.objectArray), index, numMoved);
        }
        this.currentIndex--; jtemp4 = this.currentIndex;
        this.objectArray[JR_index((void *)(this.objectArray), jtemp4)] = null;
        return oldValue;
   }
   virtual bool remove(JObject anyType)
   {
      int jtemp5;
      int jtemp6;
        if (anyType == null) {
            { int index; for (index = 0; index < this.currentIndex; index++) {
                if (this.objectArray[JR_index((void *)(this.objectArray), index)] == null) {
                    int numMoved;
                    numMoved = this.currentIndex - index - 1;
                    if (numMoved > 0) {
                        JR_arraycopy((void *)(this.objectArray), index + 1, (void *)(this.objectArray), index, numMoved);
                    }
                    this.currentIndex--; jtemp6 = this.currentIndex;
                    this.objectArray[JR_index((void *)(this.objectArray), jtemp6)] = null;
                    return true;
                }
            } }
        } else {
            { int index; for (index = 0; index < this.currentIndex; index++) {
                if (anyType == this.objectArray[JR_index((void *)(this.objectArray), index)] || anyType.equals(this.objectArray[JR_index((void *)(this.objectArray), index)])) {
                    int numMoved;
                    numMoved = this.currentIndex - index - 1;
                    if (numMoved > 0) {
                        JR_arraycopy((void *)(this.objectArray), index + 1, (void *)(this.objectArray), index, numMoved);
                    }
                    this.currentIndex--; jtemp5 = this.currentIndex;
                    this.objectArray[JR_index((void *)(this.objectArray), jtemp5)] = null;
                    return true;
                }
            } }
        }
        return false;
   }
   virtual bool removeAll2(BasicArrayList list)
   {
        bool result;
        int size;
        result = true;
        size = list.size();
        { int index; for (index = 0; index < size; index++) {
            if (this.remove(list.get_(index))) {
            } else {
                result = 0;
            }
        } }
        return result;
   }
   virtual bool addAll2(BasicArrayList list)
   {
      int jtemp7;
        int listSize;
        this.ensureCapacity(this.currentIndex + list.currentIndex);
        listSize = list.currentIndex;
        { int index; for (index = 0; index < listSize; index++) {
            jtemp7 = this.currentIndex; this.currentIndex++;
            this.objectArray[JR_index((void *)(this.objectArray), jtemp7)] = list.objectArray[JR_index((void *)(list.objectArray), index)];
        } }
        return true;
   }
   virtual bool addAllList(BasicArrayList list)
   {
        JObject * newObjectArray;
        newObjectArray = (void *)(list.toArray());
        return this.addAll((void *)(newObjectArray));
   }
   virtual bool addAll(JObject * newObjectArray)
   {
        int numSize;
        numSize = JR_len(newObjectArray);
        this.ensureCapacity(this.currentIndex + numSize);
        JR_arraycopy((void *)(newObjectArray), 0, (void *)(this.objectArray), this.currentIndex, numSize);
        this.currentIndex += numSize;
        return numSize != 0;
   }
   virtual void ensureCapacity(int minSize)
   {
        int oldCapacity;
        oldCapacity = JR_len(this.objectArray);
        if (minSize > oldCapacity) {
            int newCapacity;
            newCapacity = ((oldCapacity * 3) >> 1) + 1;
            if (newCapacity < minSize) {
                newCapacity = minSize;
            }
            this.objectArray = (void *)(this.arrayUtil.copyOf((void *)(this.objectArray), newCapacity));
        }
   }
   virtual void trimToSize()
   {
        int oldCapacity;
        oldCapacity = JR_len(this.objectArray);
        if (this.currentIndex < oldCapacity) {
            this.objectArray = (void *)(this.arrayUtil.copyOf((void *)(this.objectArray), this.currentIndex));
        }
   }
   virtual int indexOf(JObject anyType)
   {
        if (anyType == null) {
            { int i; for (i = 0; i < this.currentIndex; i++) {
                if (this.objectArray[JR_index((void *)(this.objectArray), i)] == null) {
                    return i;
                }
            } }
        } else {
            { int i; for (i = 0; i < this.currentIndex; i++) {
                if (anyType.equals(this.objectArray[JR_index((void *)(this.objectArray), i)])) {
                    return i;
                }
            } }
        }
        return -1;
   }
   virtual int lastIndexOf(JObject anyType)
   {
        if (anyType == null) {
            { int i; for (i = this.currentIndex - 1; i >= 0; i--) {
                if (this.objectArray[JR_index((void *)(this.objectArray), i)] == null) {
                    return i;
                }
            } }
        } else {
            { int i; for (i = this.currentIndex - 1; i >= 0; i--) {
                if (anyType.equals(this.objectArray[JR_index((void *)(this.objectArray), i)])) {
                    return i;
                }
            } }
        }
        return -1;
   }
   virtual JObject get_(int index)
   {
      CommonLabels jtemp8;
        if (index >= this.currentIndex) {
            StringMaker stringBuffer;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            jtemp8 = CommonLabels_getInstance();
            stringBuffer.append(jtemp8.INDEX_LABEL);
            stringBuffer.appendint(index);
            stringBuffer.append((BasicArrayList_jclinit(), BasicArrayList_SIZE));
            stringBuffer.appendint(this.currentIndex);
            JR_throw((IndexOutOfBoundsException { }).jinit_IndexOutOfBoundsException_1(stringBuffer.toString()));
        }
        return this.objectArray[JR_index((void *)(this.objectArray), index)];
   }
   virtual JObject set_(int index, JObject element)
   {
      CommonLabels jtemp9;
        JObject oldValue;
        if (index >= this.currentIndex) {
            StringMaker stringBuffer;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            jtemp9 = CommonLabels_getInstance();
            stringBuffer.append(jtemp9.INDEX_LABEL);
            stringBuffer.appendint(index);
            stringBuffer.append((BasicArrayList_jclinit(), BasicArrayList_SIZE));
            stringBuffer.appendint(this.currentIndex);
            JR_throw((IndexOutOfBoundsException { }).jinit_IndexOutOfBoundsException_1(stringBuffer.toString()));
        }
        oldValue = this.objectArray[JR_index((void *)(this.objectArray), index)];
        this.objectArray[JR_index((void *)(this.objectArray), index)] = element;
        return oldValue;
   }
   virtual void clear()
   {
        { int i; for (i = 0; i < this.currentIndex; i++) {
            this.objectArray[JR_index((void *)(this.objectArray), i)] = null;
        } }
        this.currentIndex = 0;
   }
   virtual int size()
   {
        return this.currentIndex;
   }
   virtual bool isEmpty()
   {
        return this.currentIndex == 0;
   }
   virtual bool contains(JObject anyType)
   {
        return this.indexOf(anyType) >= 0;
   }
   virtual JObject * toArray()
   {
        return this.arrayUtil.copyOf((void *)(this.objectArray), this.currentIndex);
   }
   virtual JObject * toArrayType(JObject * objectArray)
   {
        if (JR_len(objectArray) < this.currentIndex) {
            return this.arrayUtil.copyOfType((void *)(this.objectArray), this.currentIndex, JR_arrayClass(objectArray));
        }
        JR_arraycopy((void *)(this.objectArray), 0, (void *)(objectArray), 0, this.currentIndex);
        if (JR_len(objectArray) > this.currentIndex) {
            objectArray[JR_index((void *)(objectArray), this.currentIndex)] = null;
        }
        return objectArray;
   }
   virtual JObject clone()
   {
        int size;
        BasicArrayList list;
        JObject anyType;
        size = this.size();
        list = (BasicArrayListS { }).jinit_BasicArrayListS_1(size);
        anyType = null;
        { int index; for (index = 0; index < size; index++) {
            anyType = this.objectArray[JR_index((void *)(this.objectArray), index)];
            list.add(anyType);
        } }
        return list;
   }
   virtual JString toString()
   {
      CommonSeps jtemp10;
      JObject jtemp11;
        JString COMMA_SEP;
        StringMaker stringBuffer;
        jtemp10 = CommonSeps_getInstance();
        COMMA_SEP = jtemp10.COMMA_SEP;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        { int index; for (index = 0; index < this.currentIndex; index++) {
            jtemp11 = this.objectArray[JR_index((void *)(this.objectArray), index)];
            stringBuffer.append(jtemp11.toString());
            stringBuffer.append(COMMA_SEP);
        } }
        return stringBuffer.toString();
   }
};

JString BasicArrayList_SIZE;

void BasicArrayList_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   BasicArrayList_SIZE = JR_lit(", Size: ");
}


