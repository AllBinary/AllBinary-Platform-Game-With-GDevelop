#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify
# package org.allbinary.game.configuration.persistance

defmodule JSONPersistance do
  def unquote(:"$handle_undefined_function")(name, args), do: JR.inherited(__MODULE__, name, args)

  def jrc(), do: 1
  def jsuper(), do: BasicPersitance
  def jstatic_method?(:jm_recordName, 1), do: true
  def jstatic_method?(_, _), do: false

  def jparam_type(:jm_getRecordId), do: AbeClientInformationInterface
  def jparam_type(:jm_loadAll), do: AbeClientInformationInterface
  def jparam_type(_), do: nil

def jstatic_JSON_(), do: "JSON "
  def jstatic_set_JSON_(value), do: JR.static_put(__MODULE__, :JSON_, value)

  def jdefaults(this) do
    _ = this
    JR.put(this, :tsUtil, nil)
    nil
  end

  def jinitfields(this) do
    f = JR.frame()
    _ = f
    _ = this
        JR.rput(this, :tsUtil, TsUtil.jm_getInstance())
    nil
  end


  def jnew(p_recordId) when (is_binary(p_recordId) or is_nil(p_recordId)) do
    this = JR.alloc(__MODULE__)
    jinit(this, p_recordId)
    this
  end

  def jinit(this, p_recordId) when (is_binary(p_recordId) or is_nil(p_recordId)) do
    JR.method(fn ->
      f = JR.frame()
      _ = f
        BasicPersitance.jinit(this, p_recordId)
        JSONPersistance.jinitfields(this)
    end)
  end


  def jm_getRecordId(this, p_client) do
    _ = this
    JSONPersistance.jm_recordName(JR.scall(BasicPersitance, :jm_getRecordId, [this, p_client]))
  end


  def jm_recordName(p_fullName) when (is_binary(p_fullName) or is_nil(p_fullName)) do
    JR.method(fn ->
      _ = nil
        if (JR.string_length(p_fullName) <= 32) do
            throw({:jreturn, p_fullName})
        end
        l_suffix = J.Integer.jm_toHexString(JR.hash_code(p_fullName))
        throw({:jreturn, JR.str(JR.substring(p_fullName, 0, JR.int32(31 - JR.string_length(l_suffix)))) <> "_" <> JR.str(l_suffix)})
    end)
  end

  def jm_recordName(a1), do: JR.scall(BasicPersitance, :jm_recordName, [a1])


  def jm_loadAll(this, p_abeClientInformation) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(this, :jm_loadAll, [p_abeClientInformation, 1])
    end)
  end


  def jm_loadAll(this, p_abeClientInformation, p_size) when is_integer(p_size) do
    JR.method(fn ->
      _ = this
      f = JR.frame()
      _ = f
        l_recordStore = RecordStore.jm_openRecordStore(JR.call(this, :jm_getRecordId, [p_abeClientInformation]), true)
        l_recordEnum = JR.call(l_recordStore, :jm_enumerateRecords, [NullRecordFilter.jstatic_NULL_RECORD_FILTER(), NullRecordComparator.jstatic_NULL_RECORD_COMPARATOR(), true])
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JR.get(JR.get(this, :persistanceStrings), :NUMBER_OF_RECORDS)]), :jm_appendint, [JR.int32(JR.call(l_recordEnum, :jm_numRecords, []))]), :jm_toString, []), this, JR.get(JR.get(this, :persistanceStrings), :LOAD_ALL)])
        l_smallIntegerSingletonFactory = SmallIntegerSingletonFactory.jm_getInstance()
        l_stringBuffer = StringMaker.jnew()
        JR.lset(f, :byteArrayInputStream, nil)
        JR.lset(f, :inputStream, nil)
        JR.lset(f, :value, nil)
        JR.lset(f, :id, 0)
        JR.jwhile(fn -> JR.call(l_recordEnum, :jm_hasNextElement, []) end, fn ->
            JR.lset(f, :id, JR.call(l_recordEnum, :jm_nextRecordId, []))
            JR.call(l_stringBuffer, :jm_delete, [0, JR.call(l_stringBuffer, :jm_length, [])])
            JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(JR.call(l_stringBuffer, :jm_append, [JSONPersistance.jstatic_JSON_()]), :jm_append, [JR.get(JR.get(this, :persistanceStrings), :LOADING_ID)]), :jm_appendint, [JR.lget(f, :id)]), :jm_toString, []), this, JR.get(JR.get(this, :persistanceStrings), :LOAD_ALL)])
            JR.lset(f, :byteArrayInputStream, ByteArrayInputStream.jnew(JR.call(JR.get(this, :tsUtil), :jm_getRecord, [l_recordStore, JR.lget(f, :id)])))
            JR.lset(f, :inputStream, DataInputStream.jnew(JR.lget(f, :byteArrayInputStream)))
            (jloop_n67388 = fn jloop_n67388, l_index ->
              if (l_index < p_size) do
                JR.lset(f, :value, JR.call(JR.lget(f, :inputStream), :jm_readUTF, []))
                JR.call(JR.get(this, :logUtil), :jm_putF, [JR.lget(f, :value), this, JR.get(JR.get(this, :persistanceStrings), :LOAD_ALL)])
                JR.call(JR.get(this, :valueList), :jm_add, [JR.lget(f, :value)])
                jloop_n67388.(jloop_n67388, JR.int32(l_index + 1))
              end
            end
            jloop_n67388.(jloop_n67388, 0))
            JR.call(JR.get(this, :idList), :jm_add, [JR.call(l_smallIntegerSingletonFactory, :jm_getAt, [JR.lget(f, :id)])])
        end)
        JR.call(l_recordStore, :jm_closeRecordStore, [])
    end)
  end

  def jm_loadAll(this, a1, a2), do: JR.scall(BasicPersitance, :jm_loadAll, [this, a1, a2])


  def jm_save(this, p_abeClientInformation, p_stringAsJSON) when (is_binary(p_stringAsJSON) or is_nil(p_stringAsJSON)) do
    JR.method(fn ->
      _ = this
      _ = nil
        JR.call(JR.get(this, :logUtil), :jm_putF, [JR.call(JR.call(JR.call(JR.call(StringMaker.jnew(), :jm_append, [JSONPersistance.jstatic_JSON_()]), :jm_append, [JR.get(JR.get(this, :persistanceStrings), :SAVING)]), :jm_append, [p_stringAsJSON]), :jm_toString, []), this, JR.get(JR.get(this, :commonStrings), :SAVE)])
        l_recordStore = RecordStore.jm_openRecordStore(JR.call(this, :jm_getRecordId, [p_abeClientInformation]), true)
        l_byteArrayOutputStream = J.ByteArrayOutputStream.jnew()
        l_outputStream = DataOutputStream.jnew(l_byteArrayOutputStream)
        JR.call(l_outputStream, :jm_writeUTF, [p_stringAsJSON])
        l_savedGameBytes = JR.call(l_byteArrayOutputStream, :jm_toByteArray, [])
        try do
            l_records = JR.call(l_recordStore, :jm_enumerateRecords, [NullRecordFilter.jstatic_NULL_RECORD_FILTER(), NullRecordComparator.jstatic_NULL_RECORD_COMPARATOR(), false])
            try do
                if JR.call(l_records, :jm_hasNextElement, []) do
                    JR.call(l_recordStore, :jm_setRecord, [JR.call(l_records, :jm_nextRecordId, []), l_savedGameBytes, 0, JR.alength(l_savedGameBytes)])
                else
                    JR.call(l_recordStore, :jm_addRecord, [l_savedGameBytes, 0, JR.alength(l_savedGameBytes)])
                end
            after
                JR.call(l_records, :jm_destroy, [])
            end
        after
            JR.call(l_recordStore, :jm_closeRecordStore, [])
        end
    end)
  end

  def jm_save(this, a1, a2), do: JR.scall(BasicPersitance, :jm_save, [this, a1, a2])


  def jm_getJSONAsString(this) do
    JR.method(fn ->
      _ = this
      _ = nil
        if (JR.call(JR.get(this, :valueList), :jm_size, []) > 0) do
            throw({:jreturn, JR.call(JR.get(this, :valueList), :jm_get, [0])})
        end
        throw({:jreturn, JR.get(StringUtil.jm_getInstance(), :EMPTY_STRING)})
    end)
  end
end


