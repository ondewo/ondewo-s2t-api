# Protocol Documentation
<a name="top"></a>

## Table of Contents

- [ondewo/s2t/speech-to-text.proto](#ondewo/s2t/speech-to-text.proto)
    - [AcousticModels](#ondewo.s2t.AcousticModels)
    - [AddDataToUserLanguageModelRequest](#ondewo.s2t.AddDataToUserLanguageModelRequest)
    - [CkptFile](#ondewo.s2t.CkptFile)
    - [CreateUserLanguageModelRequest](#ondewo.s2t.CreateUserLanguageModelRequest)
    - [DeleteUserLanguageModelRequest](#ondewo.s2t.DeleteUserLanguageModelRequest)
    - [LanguageModelPipelineId](#ondewo.s2t.LanguageModelPipelineId)
    - [LanguageModels](#ondewo.s2t.LanguageModels)
    - [ListS2tDomainsRequest](#ondewo.s2t.ListS2tDomainsRequest)
    - [ListS2tDomainsResponse](#ondewo.s2t.ListS2tDomainsResponse)
    - [ListS2tLanguageModelsRequest](#ondewo.s2t.ListS2tLanguageModelsRequest)
    - [ListS2tLanguageModelsResponse](#ondewo.s2t.ListS2tLanguageModelsResponse)
    - [ListS2tLanguagesRequest](#ondewo.s2t.ListS2tLanguagesRequest)
    - [ListS2tLanguagesResponse](#ondewo.s2t.ListS2tLanguagesResponse)
    - [ListS2tNormalizationPipelinesRequest](#ondewo.s2t.ListS2tNormalizationPipelinesRequest)
    - [ListS2tNormalizationPipelinesResponse](#ondewo.s2t.ListS2tNormalizationPipelinesResponse)
    - [ListS2tPipelinesRequest](#ondewo.s2t.ListS2tPipelinesRequest)
    - [ListS2tPipelinesResponse](#ondewo.s2t.ListS2tPipelinesResponse)
    - [Logging](#ondewo.s2t.Logging)
    - [NemotronStreaming](#ondewo.s2t.NemotronStreaming)
    - [OpenaiLlmOptions](#ondewo.s2t.OpenaiLlmOptions)
    - [OpenaiLlmOptions.DefaultHeadersEntry](#ondewo.s2t.OpenaiLlmOptions.DefaultHeadersEntry)
    - [OpenaiLlmOptions.LogitBiasEntry](#ondewo.s2t.OpenaiLlmOptions.LogitBiasEntry)
    - [Parakeet](#ondewo.s2t.Parakeet)
    - [PostProcessing](#ondewo.s2t.PostProcessing)
    - [PostProcessingOptions](#ondewo.s2t.PostProcessingOptions)
    - [PostProcessors](#ondewo.s2t.PostProcessors)
    - [ProcessingMetrics](#ondewo.s2t.ProcessingMetrics)
    - [ProcessingStep](#ondewo.s2t.ProcessingStep)
    - [ProcessingStep.DetailsEntry](#ondewo.s2t.ProcessingStep.DetailsEntry)
    - [PtFiles](#ondewo.s2t.PtFiles)
    - [Pyannote](#ondewo.s2t.Pyannote)
    - [S2tCloudProviderConfig](#ondewo.s2t.S2tCloudProviderConfig)
    - [S2tCloudProviderConfigAmazon](#ondewo.s2t.S2tCloudProviderConfigAmazon)
    - [S2tCloudProviderConfigDeepgram](#ondewo.s2t.S2tCloudProviderConfigDeepgram)
    - [S2tCloudProviderConfigGoogle](#ondewo.s2t.S2tCloudProviderConfigGoogle)
    - [S2tCloudProviderConfigMicrosoft](#ondewo.s2t.S2tCloudProviderConfigMicrosoft)
    - [S2tCloudServiceAmazon](#ondewo.s2t.S2tCloudServiceAmazon)
    - [S2tCloudServiceDeepgram](#ondewo.s2t.S2tCloudServiceDeepgram)
    - [S2tCloudServiceGoogle](#ondewo.s2t.S2tCloudServiceGoogle)
    - [S2tCloudServiceMicrosoft](#ondewo.s2t.S2tCloudServiceMicrosoft)
    - [S2tDescription](#ondewo.s2t.S2tDescription)
    - [S2tGetServiceInfoResponse](#ondewo.s2t.S2tGetServiceInfoResponse)
    - [S2tInference](#ondewo.s2t.S2tInference)
    - [S2tLlmPostProcessing](#ondewo.s2t.S2tLlmPostProcessing)
    - [S2tLlmPostProcessingInverseNormalizationOptions](#ondewo.s2t.S2tLlmPostProcessingInverseNormalizationOptions)
    - [S2tLlmPostProcessingNormalizationOptions](#ondewo.s2t.S2tLlmPostProcessingNormalizationOptions)
    - [S2tLlmPostProcessingSubTaskOptions](#ondewo.s2t.S2tLlmPostProcessingSubTaskOptions)
    - [S2tLlmPostProcessingSummarizationOptions](#ondewo.s2t.S2tLlmPostProcessingSummarizationOptions)
    - [S2tLlmPostProcessingTranslationOptions](#ondewo.s2t.S2tLlmPostProcessingTranslationOptions)
    - [S2tNormalization](#ondewo.s2t.S2tNormalization)
    - [S2tPipelineId](#ondewo.s2t.S2tPipelineId)
    - [Silero](#ondewo.s2t.Silero)
    - [Speech2TextConfig](#ondewo.s2t.Speech2TextConfig)
    - [StreamingServer](#ondewo.s2t.StreamingServer)
    - [StreamingSpeechRecognition](#ondewo.s2t.StreamingSpeechRecognition)
    - [SymSpell](#ondewo.s2t.SymSpell)
    - [TrainUserLanguageModelRequest](#ondewo.s2t.TrainUserLanguageModelRequest)
    - [TranscribeFileRequest](#ondewo.s2t.TranscribeFileRequest)
    - [TranscribeFileResponse](#ondewo.s2t.TranscribeFileResponse)
    - [TranscribeRequestConfig](#ondewo.s2t.TranscribeRequestConfig)
    - [TranscribeStreamRequest](#ondewo.s2t.TranscribeStreamRequest)
    - [TranscribeStreamResponse](#ondewo.s2t.TranscribeStreamResponse)
    - [Transcription](#ondewo.s2t.Transcription)
    - [TranscriptionAlternative](#ondewo.s2t.TranscriptionAlternative)
    - [TranscriptionReturnOptions](#ondewo.s2t.TranscriptionReturnOptions)
    - [TurnDecision](#ondewo.s2t.TurnDecision)
    - [TurnDetectionChatLlmOptions](#ondewo.s2t.TurnDetectionChatLlmOptions)
    - [TurnDetectionContextTurn](#ondewo.s2t.TurnDetectionContextTurn)
    - [TurnDetectionConversationContext](#ondewo.s2t.TurnDetectionConversationContext)
    - [TurnDetectionEndOfUtteranceLlmOptions](#ondewo.s2t.TurnDetectionEndOfUtteranceLlmOptions)
    - [TurnDetectionHoldBand](#ondewo.s2t.TurnDetectionHoldBand)
    - [TurnDetectionHoldBands](#ondewo.s2t.TurnDetectionHoldBands)
    - [TurnDetectionOndewoDeFusionOptions](#ondewo.s2t.TurnDetectionOndewoDeFusionOptions)
    - [TurnDetectionOndewoDeOptions](#ondewo.s2t.TurnDetectionOndewoDeOptions)
    - [TurnDetectionOptions](#ondewo.s2t.TurnDetectionOptions)
    - [TurnDetectionPipecatSmartTurnOptions](#ondewo.s2t.TurnDetectionPipecatSmartTurnOptions)
    - [UtteranceDetectionOptions](#ondewo.s2t.UtteranceDetectionOptions)
    - [VoiceActivityDetection](#ondewo.s2t.VoiceActivityDetection)
    - [Wav2Vec](#ondewo.s2t.Wav2Vec)
    - [Wav2VecTriton](#ondewo.s2t.Wav2VecTriton)
    - [WespeakerTsd](#ondewo.s2t.WespeakerTsd)
    - [Whisper](#ondewo.s2t.Whisper)
    - [WhisperTriton](#ondewo.s2t.WhisperTriton)
    - [WordAlternative](#ondewo.s2t.WordAlternative)
    - [WordDetail](#ondewo.s2t.WordDetail)
  
    - [Decoding](#ondewo.s2t.Decoding)
    - [InferenceBackend](#ondewo.s2t.InferenceBackend)
    - [ReasoningEffort](#ondewo.s2t.ReasoningEffort)
    - [ServiceTier](#ondewo.s2t.ServiceTier)
    - [TsdMethod](#ondewo.s2t.TsdMethod)
    - [TurnDecision.Outcome](#ondewo.s2t.TurnDecision.Outcome)
    - [TurnDecision.TurnDetector](#ondewo.s2t.TurnDecision.TurnDetector)
    - [TurnDetectionContextTurn.Role](#ondewo.s2t.TurnDetectionContextTurn.Role)
    - [VadMethod](#ondewo.s2t.VadMethod)
    - [Verbosity](#ondewo.s2t.Verbosity)
  
    - [Speech2Text](#ondewo.s2t.Speech2Text)
  
- [Scalar Value Types](#scalar-value-types)



<a name="ondewo/s2t/speech-to-text.proto"></a>
<p align="right"><a href="#top">Top</a></p>

## ondewo/s2t/speech-to-text.proto



<a name="ondewo.s2t.AcousticModels"></a>

### AcousticModels
AcousticModels contains information about different types of acoustic models.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| type | [string](#string) |  | Type of the acoustic model. |
| wav2vec | [Wav2Vec](#ondewo.s2t.Wav2Vec) |  | Configuration for the Wav2Vec model. |
| wav2vec_triton | [Wav2VecTriton](#ondewo.s2t.Wav2VecTriton) |  | Configuration for the Wav2Vec model using Triton. |
| whisper | [Whisper](#ondewo.s2t.Whisper) |  | Configuration for the Whisper model. |
| whisper_triton | [WhisperTriton](#ondewo.s2t.WhisperTriton) |  | Configuration for the Whisper model using Triton. |
| s2t_cloud_service_amazon | [S2tCloudServiceAmazon](#ondewo.s2t.S2tCloudServiceAmazon) |  | Amazon web service cloud service inference settings. |
| s2t_cloud_service_deepgram | [S2tCloudServiceDeepgram](#ondewo.s2t.S2tCloudServiceDeepgram) |  | Deepgram cloud service inference settings. |
| s2t_cloud_service_google | [S2tCloudServiceGoogle](#ondewo.s2t.S2tCloudServiceGoogle) |  | Google cloud service inference settings. |
| s2t_cloud_service_microsoft | [S2tCloudServiceMicrosoft](#ondewo.s2t.S2tCloudServiceMicrosoft) |  | Microsoft Azure cloud service inference settings. |
| parakeet | [Parakeet](#ondewo.s2t.Parakeet) |  | Configuration for the Parakeet model. |
| nemotron_streaming | [NemotronStreaming](#ondewo.s2t.NemotronStreaming) |  | Configuration for native cache-aware streaming of nemotron-3.5-asr-streaming (acoustic model type <code>nemotron_streaming</code>). Set only on a pipeline of that type; unset on every other pipeline. |






<a name="ondewo.s2t.AddDataToUserLanguageModelRequest"></a>

### AddDataToUserLanguageModelRequest
AddDataToUserLanguageModelRequest is used to request the addition of data to a user-specific language model.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| language_model_name | [string](#string) |  | Name of the language model to which to add data. Example: &quot;user_lm_1&quot; |
| zipped_data | [bytes](#bytes) |  | Zip file containing data in the form of text files. Example: A zip file with text files containing sentences or phrases in the target language. |






<a name="ondewo.s2t.CkptFile"></a>

### CkptFile
CkptFile contains information about checkpoint files.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| path | [string](#string) |  | Path to the checkpoint file. |






<a name="ondewo.s2t.CreateUserLanguageModelRequest"></a>

### CreateUserLanguageModelRequest
CreateUserLanguageModelRequest is used to request the creation of a new user-specific language model.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| language_model_name | [string](#string) |  | Name of the language model to create. Example: &quot;user_lm_1&quot; |






<a name="ondewo.s2t.DeleteUserLanguageModelRequest"></a>

### DeleteUserLanguageModelRequest
DeleteUserLanguageModelRequest is used to request the deletion of a user-specific language model.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| language_model_name | [string](#string) |  | Name of the language model to delete. Example: &quot;user_lm_1&quot; |






<a name="ondewo.s2t.LanguageModelPipelineId"></a>

### LanguageModelPipelineId
LanguageModelPipelineId contains information about a pipeline and its available language models.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| pipeline_id | [string](#string) |  | A pipeline ID. Example: &quot;pipeline_1&quot; |
| model_names | [string](#string) | repeated | A list of all available language models for the corresponding pipeline ID. Example: [&quot;model_1&quot;, &quot;model_2&quot;] |






<a name="ondewo.s2t.LanguageModels"></a>

### LanguageModels
LanguageModels contains information about language models.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| path | [string](#string) |  | Path to the directory of language models. |
| beam_size | [int64](#int64) |  | Beam size for the search algorithm. |
| default_lm | [string](#string) |  | Default language model to be selected if none is given. |
| beam_search_scorer_alpha | [float](#float) |  | Weight for the language model scorer (alpha). |
| beam_search_scorer_beta | [float](#float) |  | Weight for the word insertion penalty (beta). |






<a name="ondewo.s2t.ListS2tDomainsRequest"></a>

### ListS2tDomainsRequest
Request message to list available domains. Optionally also filters can be set.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| languages | [string](#string) | repeated | Filter for languages |
| pipeline_owners | [string](#string) | repeated | Filter for pipeline owner |






<a name="ondewo.s2t.ListS2tDomainsResponse"></a>

### ListS2tDomainsResponse
Response message to list available domains


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| domains | [string](#string) | repeated | domains available. Example: [&quot;medical&quot;, &quot;finance&quot;] |






<a name="ondewo.s2t.ListS2tLanguageModelsRequest"></a>

### ListS2tLanguageModelsRequest
ListS2tLanguageModelsRequest is used to request a list of available language models for specified pipelines.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| ids | [string](#string) | repeated | List of pipeline IDs to retrieve their available language models. Example: [&quot;pipeline_1&quot;, &quot;pipeline_2&quot;] |






<a name="ondewo.s2t.ListS2tLanguageModelsResponse"></a>

### ListS2tLanguageModelsResponse
ListS2tLanguageModelsResponse is used to return the available language models for specified pipelines.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| lm_pipeline_ids | [LanguageModelPipelineId](#ondewo.s2t.LanguageModelPipelineId) | repeated | Response is a list of <code>LanguageModelPipelineId</code>, where each element contains a pipeline ID and its associated language models. Example: [{pipeline_id: &quot;pipeline_1&quot;, model_names: [&quot;model_1&quot;, &quot;model_2&quot;]}, {pipeline_id: &quot;pipeline_2&quot;, model_names: [&quot;model_3&quot;]}] |






<a name="ondewo.s2t.ListS2tLanguagesRequest"></a>

### ListS2tLanguagesRequest
ListS2tLanguagesRequest is used to request a list of available languages. Optionally, filters can be set.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| domains | [string](#string) | repeated | Filter for domains. Example: [&quot;medical&quot;, &quot;finance&quot;] |
| pipeline_owners | [string](#string) | repeated | Filter for pipeline owners. Example: [&quot;ondewo&quot;, &quot;partner_company&quot;] |






<a name="ondewo.s2t.ListS2tLanguagesResponse"></a>

### ListS2tLanguagesResponse
Response message to list available languages


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| languages | [string](#string) | repeated | available languages |






<a name="ondewo.s2t.ListS2tNormalizationPipelinesRequest"></a>

### ListS2tNormalizationPipelinesRequest
The request message for <code>ListS2tNormalizationPipelines</code>.

Filter pipelines by attributes in request.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| language | [string](#string) |  | Optional. Define the language. |






<a name="ondewo.s2t.ListS2tNormalizationPipelinesResponse"></a>

### ListS2tNormalizationPipelinesResponse
The response message for <code>ListS2tNormalizationPipelines</code>.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| s2t_normalization_pipelines | [string](#string) | repeated | Required. Representation of a list of normalization pipelines configurations. Retrieved by <code>ListS2tNormalizationPipelines</code>, containing the configurations of normalization pipelines with the specifications received in the <code>ListS2tNormalizationPipelinesRequest</code>. |






<a name="ondewo.s2t.ListS2tPipelinesRequest"></a>

### ListS2tPipelinesRequest
Request to list all speech-to-text pipelines. Optionally also filter criteria can be set


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| languages | [string](#string) | repeated | Filter for languages |
| pipeline_owners | [string](#string) | repeated | Filter for pipeline owners |
| domains | [string](#string) | repeated | Filter for domains |
| registered_only | [bool](#bool) |  | If true, return only registered pipelines. Default false: return registered and persisted (from config files) configs. |






<a name="ondewo.s2t.ListS2tPipelinesResponse"></a>

### ListS2tPipelinesResponse
ListS2tPipelinesResponse is used to return a list of all speech-to-text pipelines.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| pipeline_configs | [Speech2TextConfig](#ondewo.s2t.Speech2TextConfig) | repeated | A list of <code>Speech2TextConfig</code> message instances containing the configuration of each pipeline. Example: [{id: &quot;pipeline_1&quot;, description: {language: &quot;en&quot;}, active: true, ...}, {id: &quot;pipeline_2&quot;, description: {language: &quot;fr&quot;}, active: true, ...}] |






<a name="ondewo.s2t.Logging"></a>

### Logging
Logging contains configuration for logging.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| type | [string](#string) |  | Type of logging. |
| path | [string](#string) |  | Path for logging. |






<a name="ondewo.s2t.NemotronStreaming"></a>

### NemotronStreaming
NemotronStreaming contains the configuration of native cache-aware streaming of nemotron-3.5-asr-streaming on Triton (acoustic model type <code>nemotron_streaming</code>): a stream keeps one Triton sequence per utterance open on the streaming model and sends every audio chunk to it once, instead of re-transcribing the growing utterance. The offline model serves everything else: the fallback when a sequence fails, the word timings of a final, and the non-streaming endpoints. Both models must be served by the same Triton inference server.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| triton_model_name | [string](#string) |  | Name of the Triton streaming model (sequence batcher; inputs <code>audio_chunk</code>, <code>language</code>, <code>lookahead</code>, output <code>transcription</code>: the whole text of the sequence so far, and optionally <code>detected_language</code>). |
| triton_model_version | [string](#string) | optional | Version of the Triton streaming model. Unset: &quot;1&quot;. |
| offline_triton_model_name | [string](#string) |  | Name of the Triton offline model, with the input and output contract of the Parakeet model. |
| offline_triton_model_version | [string](#string) | optional | Version of the Triton offline model. Unset: &quot;1&quot;. |
| check_status_timeout | [int64](#int64) | optional | Timeout in seconds for checking the status of both models at start-up. Unset: 2. |
| triton_server_host | [string](#string) |  | Host name of the triton inference server that serves both models |
| triton_server_port | [int64](#int64) | optional | Port number of the triton inference server that serves both models. Unset: 8001. |
| language | [string](#string) | optional | Language prompt sent at the start of each sequence: a locale of the model (BCP-47, e.g. &apos;de-DE&apos;) or &apos;auto&apos;. Unset: &apos;de-DE&apos;. A request overrides it with <code>TranscribeRequestConfig.language</code>. |
| lookahead | [int64](#int64) | optional | Right context of the streaming model in 80 ms frames (0, 1, 3, 6 or 13; chunks of 80, 160, 320, 560 or 1120 ms), sent at the start of each sequence. Unset: the default of the model. A request overrides it with <code>TranscribeRequestConfig.acoustic_model_lookahead</code>. |
| word_timing | [string](#string) | optional | Where the word timings of a final come from: &apos;offline&apos; (one offline transcription of the utterance, run concurrently with the end of the sequence, only when the client asks for word timings) or &apos;none&apos; (no word timings). Unset: &apos;offline&apos;. |
| final_from_offline | [bool](#bool) |  | Take the text of every final from the offline transcription too (one offline call per final, whether or not word timings are asked for). Defaults to false: the final is the text of the streaming model. |
| apply_transcribe_not_final_period | [bool](#bool) |  | Emit a non-final transcription at most once per <code>transcribe_not_final_period_seconds</code> of audio. Defaults to false: a non-final transcription after every processed audio chunk whose text changed. |
| request_timeout_seconds | [float](#float) | optional | Client timeout in seconds of one request to the streaming model; a timeout counts as a failure of the sequence (fallback to the offline model). Must be positive. Unset: 10. |






<a name="ondewo.s2t.OpenaiLlmOptions"></a>

### OpenaiLlmOptions
Configuration options for OpenAI client chat completion requests used in turn detection and LLM post-processing.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| api_key | [string](#string) | optional | Optional. The API key used to authenticate with the OpenAI API. |
| organization | [string](#string) | optional | Optional. The organization ID associated with the OpenAI account, used for billing and access control. |
| project | [string](#string) | optional | Optional. The project ID associated with the OpenAI account. |
| webhook_secret | [string](#string) | optional | Optional. The webhook secret used to validate incoming webhook events from OpenAI. |
| base_url | [string](#string) | optional | Optional. The base URL for the OpenAI API. Overrides the default endpoint, useful for proxies or compatible third-party providers. |
| websocket_base_url | [string](#string) | optional | Optional. The base URL for OpenAI WebSocket connections. Overrides the default WebSocket endpoint. |
| timeout | [float](#float) | optional | Optional. The timeout in seconds for requests to the OpenAI API. Applies to the entire request lifecycle including connection, sending, and receiving. |
| max_retries | [int32](#int32) | optional | Optional. The maximum number of retries to attempt when a request fails due to a transient error. Defaults to 2. |
| default_headers | [OpenaiLlmOptions.DefaultHeadersEntry](#ondewo.s2t.OpenaiLlmOptions.DefaultHeadersEntry) | repeated | Optional. Default HTTP headers to include with every request to the OpenAI API. |
| default_query | [google.protobuf.Struct](#google.protobuf.Struct) | optional | Optional. Default query parameters to append to every request URL sent to the OpenAI API. Values can be of any type (string, number, boolean, list), hence the use of Struct. |
| strict_response_validation | [bool](#bool) | optional | Optional. If true, enables strict validation of response payloads returned by the OpenAI API. |
| model | [string](#string) |  | Required. The name or identifier of the OpenAI model to use for chat completion (e.g., "gpt-4o", "gpt-4o-mini", "o3"). |
| frequency_penalty | [float](#float) | optional | Optional. A number between -2.0 and 2.0. Positive values penalize new tokens based on their existing frequency in the text so far, decreasing the likelihood of the model repeating the same line verbatim. |
| logit_bias | [OpenaiLlmOptions.LogitBiasEntry](#ondewo.s2t.OpenaiLlmOptions.LogitBiasEntry) | repeated | Optional. Modifies the likelihood of specified tokens appearing in the completion. Maps token IDs (as strings) to bias values from -100 to 100. Mathematically added to the logits before sampling. |
| logprobs | [bool](#bool) | optional | Optional. Whether to return log probabilities of the output tokens. If true, returns the log probabilities of each output token in the response. |
| max_completion_tokens | [int32](#int32) | optional | Optional. An upper bound for the number of tokens that can be generated for a completion, including visible output tokens and reasoning tokens. |
| max_tokens | [int32](#int32) | optional | Optional. The maximum number of tokens that can be generated in the chat completion. Deprecated in favor of max_completion_tokens. |
| metadata | [google.protobuf.Struct](#google.protobuf.Struct) | optional | Optional. Set of 16 key-value pairs that can be attached to an object. This can be useful for storing additional information about the object in a structured format, and querying for objects via API or the dashboard. |
| n | [int32](#int32) | optional | Optional. The number of chat completion choices to generate for each input message. Note that costs are multiplied by the number of choices generated. |
| presence_penalty | [float](#float) | optional | Optional. A number between -2.0 and 2.0. Positive values penalize new tokens based on whether they have already appeared in the text, increasing the likelihood of the model discussing new topics. |
| prompt_cache_key | [string](#string) | optional | Optional. Used by OpenAI to cache responses for similar requests to optimize your cache hit rates. Replaces the `user` field. [Learn more](https://platform.openai.com/docs/guides/prompt-caching). |
| reasoning_effort | [ReasoningEffort](#ondewo.s2t.ReasoningEffort) | optional | Optional. Constrains effort on reasoning for [reasoning models](https://platform.openai.com/docs/guides/reasoning). Currently supported values are `none`, `minimal`, `low`, `medium`, `high`, and `xhigh`. Reducing reasoning effort can result in faster responses and fewer tokens used on reasoning in a response. |
| seed | [int64](#int64) | optional | Optional. If specified, the system will make a best effort to sample deterministically given the same seed and parameters, enabling reproducible outputs. |
| service_tier | [ServiceTier](#ondewo.s2t.ServiceTier) | optional | Optional. Specifies the processing type used for serving the request. - If set to 'auto', then the request will be processed with the service tier configured in the Project settings. Unless otherwise configured, the Project will use 'default'. - If set to 'default', then the request will be processed with the standard pricing and performance for the selected model. - If set to '[flex](https://platform.openai.com/docs/guides/flex-processing)' or '[priority](https://openai.com/api-priority-processing/)', then the request will be processed with the corresponding service tier. - When not set, the default behavior is 'auto'. When the `service_tier` parameter is set, the response body will include the `service_tier` value based on the processing mode actually used to serve the request. This response value may be different from the value set in the parameter. |
| stop | [string](#string) | repeated | Optional. Not supported with latest reasoning models `o3` and `o4-mini`. Up to 4 sequences where the API will stop generating further tokens. The returned text will not contain the stop sequence. |
| store | [bool](#bool) | optional | Optional. Whether to store the output of this chat completion request for use in model distillation, evals, or the stored completions dashboard. |
| temperature | [float](#float) | optional | Optional. What sampling temperature to use, between 0 and 2. Higher values (e.g., 0.8) make the output more random, while lower values (e.g., 0.2) make it more focused and deterministic. |
| top_logprobs | [int32](#int32) | optional | Optional. An integer between 0 and 20 specifying the number of most likely tokens to return at each token position, each with an associated log probability. Requires logprobs to be true. |
| top_p | [float](#float) | optional | Optional. An alternative to sampling with temperature, called nucleus sampling. The model considers only the tokens with top_p probability mass. Ranges from 0 to 1. |
| user | [string](#string) | optional | Optional. This field is being replaced by `safety_identifier` and `prompt_cache_key`. Use `prompt_cache_key` instead to maintain caching optimizations. A stable identifier for your end-users. Used to boost cache hit rates by better bucketing similar requests and to help OpenAI detect and prevent abuse. [Learn more](https://platform.openai.com/docs/guides/safety-best-practices#safety-identifiers). |
| verbosity | [Verbosity](#ondewo.s2t.Verbosity) | optional | Optional. Constrains the verbosity of the model's response. Lower values will result in more concise responses, while higher values will result in more verbose responses. Currently supported values are `low`, `medium`, and `high`. |
| extra_headers | [google.protobuf.Struct](#google.protobuf.Struct) | optional | Optional. Additional HTTP headers to send with the request. These are merged with and override default_headers for this specific request only. |
| extra_query | [google.protobuf.Struct](#google.protobuf.Struct) | optional | Optional. Additional query parameters to send with the request. These are merged with and override default_query for this specific request only. |
| extra_body | [google.protobuf.Struct](#google.protobuf.Struct) | optional | Optional. Additional JSON properties to include in the request body. Useful for accessing new or undocumented API parameters. |






<a name="ondewo.s2t.OpenaiLlmOptions.DefaultHeadersEntry"></a>

### OpenaiLlmOptions.DefaultHeadersEntry



| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| key | [string](#string) |  |  |
| value | [string](#string) |  |  |






<a name="ondewo.s2t.OpenaiLlmOptions.LogitBiasEntry"></a>

### OpenaiLlmOptions.LogitBiasEntry



| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| key | [string](#string) |  |  |
| value | [int32](#int32) |  |  |






<a name="ondewo.s2t.Parakeet"></a>

### Parakeet
Parakeet contains information about the Parakeet model.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| triton_model_name | [string](#string) |  | Name of the Triton model. |
| triton_model_version | [string](#string) |  | Version of the Triton model. |
| check_status_timeout | [int64](#int64) |  | Timeout for checking model status. |
| triton_server_host | [string](#string) |  | Host name of triton inference server that serves the Parakeet model |
| triton_server_port | [int64](#int64) |  | Port number of triton inference server that serves the Parakeet model |






<a name="ondewo.s2t.PostProcessing"></a>

### PostProcessing
PostProcessing contains the configuration for post-processing.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| pipeline | [string](#string) | repeated | List of names of active post-processors. |
| post_processors | [PostProcessors](#ondewo.s2t.PostProcessors) |  | Post-processor configurations. |






<a name="ondewo.s2t.PostProcessingOptions"></a>

### PostProcessingOptions
Configuration of the post-processing options


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| spelling_correction | [bool](#bool) |  | Whether to use spelling correction |
| normalize | [bool](#bool) |  | Whether to disable normalization |
| config | [PostProcessing](#ondewo.s2t.PostProcessing) |  | Post-processing configuration specifying the active post-processors in the pipeline, as well as their individual configuration. If not set, all values are replaced by the ones in current pipeline. |
| llm_post_processing | [bool](#bool) |  | Whether to disable LLM post-processing |






<a name="ondewo.s2t.PostProcessors"></a>

### PostProcessors
PostProcessors contains configurations for post-processors.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| sym_spell | [SymSpell](#ondewo.s2t.SymSpell) |  | Configuration of the SymSpell spelling correction. |
| normalization | [S2tNormalization](#ondewo.s2t.S2tNormalization) |  | Configuration of the normalization object. |
| llm_post_processing | [S2tLlmPostProcessing](#ondewo.s2t.S2tLlmPostProcessing) |  | Configuration of the LLM post-processing. |






<a name="ondewo.s2t.ProcessingMetrics"></a>

### ProcessingMetrics
ProcessingMetrics are the measurements and decisions of the server's processing steps for one response (<code>TranscribeStreamResponse.processing_metrics</code>, <code>TranscribeFileResponse.processing_metrics</code>), requested with <code>TranscriptionReturnOptions.return_processing_metrics</code>. Each step is one call of one component, in the order the server ran them. The server collects them with timers only, at no extra model call.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| steps | [ProcessingStep](#ondewo.s2t.ProcessingStep) | repeated | The steps, in the order they started. Which steps a response carries: see the field that holds this message. |
| dropped_steps | [int32](#int32) |  | Steps recorded but not sent, because the steps of one utterance exceeded the server's cap (the oldest ones are dropped first, e.g. voice activity searches of a long silence). 0 normally. |
| audio_received_seconds | [double](#double) |  | Seconds of audio the server had received when it built this response (TranscribeFile: the file's duration). |
| elapsed_seconds | [double](#double) |  | Seconds since the request started (the stream's first request, or the file request) when the server built this response. For a client that streams in real time, <code>elapsed_seconds - audio_received_seconds</code> is how far the server lags behind the audio. |






<a name="ondewo.s2t.ProcessingStep"></a>

### ProcessingStep
ProcessingStep is one call of one processing component of the server: what it took, what it scored and what it decided. The component and step names and the decision values are listed in the ondewo-s2t documentation (<code>docs/PROCESSING_METRICS.md</code>); a newer server may add names, so a client must accept unknown ones.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| component | [string](#string) |  | The component, e.g. <code>preprocessing</code>, <code>vad</code>, <code>acoustic_model</code>, <code>word_timing</code>, <code>turn_detection</code>, <code>target_speaker_detection</code>, <code>postprocessing</code>, <code>utterance</code>, <code>response</code>. |
| step | [string](#string) |  | The step within the component, e.g. <code>end_search</code> of <code>vad</code>, <code>partial</code> or <code>final</code> of <code>acoustic_model</code>, <code>verdict</code> of <code>turn_detection</code>. |
| stream_time_seconds | [double](#double) |  | Seconds of audio of the stream the server had processed when the step ran (the end of the newest processed chunk; TranscribeFile: the file's duration). |
| start_seconds | [double](#double) |  | When the step started, in seconds since the request started. |
| duration_ms | [double](#double) |  | How long the step took, in milliseconds (wall clock, including waiting for a remote model). |
| score | [double](#double) | optional | The component's score where it has one: the end-of-turn probability of a turn detector, the speaker similarity of target speaker detection, the confidence of an acoustic model that returns one. Unset otherwise. |
| threshold | [double](#double) | optional | The threshold the score was compared with, where the decision is a threshold on the score. Unset otherwise. |
| decision | [string](#string) |  | What the step decided, e.g. <code>found</code> / <code>not_found</code> (voice activity detection), <code>finished</code> / <code>not_finished</code> (turn detection), <code>accepted</code> / <code>rejected</code> (target speaker detection), <code>changed</code> / <code>unchanged</code> (post-processing). Empty for a step that only measures. |
| details | [ProcessingStep.DetailsEntry](#ondewo.s2t.ProcessingStep.DetailsEntry) | repeated | Further measurements of the step as text, e.g. <code>audio_seconds</code>, <code>model</code>, <code>boundary_seconds</code>. Never the transcription or any other content of the caller's speech. |






<a name="ondewo.s2t.ProcessingStep.DetailsEntry"></a>

### ProcessingStep.DetailsEntry



| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| key | [string](#string) |  |  |
| value | [string](#string) |  |  |






<a name="ondewo.s2t.PtFiles"></a>

### PtFiles
PtFiles contains information about PT files.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| path | [string](#string) |  | Path to the PT files. |
| step | [string](#string) |  | Step for the PT files. |






<a name="ondewo.s2t.Pyannote"></a>

### Pyannote
Pyannote contains configuration for the Pyannote voice activity detection model.

Library: <a href="https://github.com/pyannote/pyannote-audio/blob/develop/tutorials/voice_activity_detection.ipynb">pyannote-audio</a>


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| model_name | [string](#string) |  | Full name of the Pyannote model. |
| min_audio_size | [int64](#int64) |  | Minimum audio size for processing. |
| min_duration_off | [float](#float) |  | Fill inactive regions shorter than that many seconds. Example <a href="https://github.com/pyannote/pyannote-audio/blob/develop/tutorials/voice_activity_detection.ipynb">notebook</a> |
| min_duration_on | [float](#float) |  | Remove active regions shorter than that many seconds. Example <a href="https://github.com/pyannote/pyannote-audio/blob/develop/tutorials/voice_activity_detection.ipynb">notebook</a> |
| triton_server_host | [string](#string) |  | Host name of triton inference server that serves the Pyannote model |
| triton_server_port | [int64](#int64) |  | Port number of triton inference server that serves the Pyannote model |






<a name="ondewo.s2t.S2tCloudProviderConfig"></a>

### S2tCloudProviderConfig
Configuration for cloud provider settings for Speech-to-Text (S2T).


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| s2t_cloud_provider_config_amazon | [S2tCloudProviderConfigAmazon](#ondewo.s2t.S2tCloudProviderConfigAmazon) | optional | Optional. Configuration for Amazon web service speech-to-text provider. |
| s2t_cloud_provider_config_deepgram | [S2tCloudProviderConfigDeepgram](#ondewo.s2t.S2tCloudProviderConfigDeepgram) | optional | Optional. Configuration for DeepGram speech-to-text provider. |
| s2t_cloud_provider_config_google | [S2tCloudProviderConfigGoogle](#ondewo.s2t.S2tCloudProviderConfigGoogle) | optional | Optional. Configuration for Google speech-to-text provider. |
| s2t_cloud_provider_config_microsoft | [S2tCloudProviderConfigMicrosoft](#ondewo.s2t.S2tCloudProviderConfigMicrosoft) | optional | Optional. Configuration for Microsoft Azure speech-to-text provider. |






<a name="ondewo.s2t.S2tCloudProviderConfigAmazon"></a>

### S2tCloudProviderConfigAmazon
Configuration details specific to the Amazon web service speech-to-text provider.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| enable_partial_results_stabilization | [bool](#bool) | optional | Optional. Enables or disables <code>partial_results_stabilization</code> feature. More details at: <a href="https://docs.aws.amazon.com/transcribe/latest/dg/streaming-partial-results.html#streaming-partial-result-stabilization">https://docs.aws.amazon.com/transcribe/latest/dg/streaming-partial-results.html#streaming-partial-result-stabilization</a> |
| partial_results_stability | [string](#string) | optional | Optional. You can use this field to set the stability level of the transcription results. A higher stability level means that the transcription results are less likely to change. Higher stability levels can come with lower overall transcription accuracy. Acceptable values: [&quot;low&quot;, &quot;medium&quot;, &quot;high&quot;]. Defaults to &quot;high&quot; if not set explicitly. More details at: <a href="https://aws.amazon.com/blogs/machine-learning/amazon-transcribe-now-supports-partial-results-stabilization-for-streaming-audio/">https://aws.amazon.com/blogs/machine-learning/amazon-transcribe-now-supports-partial-results-stabilization-for-streaming-audio/</a> |
| language_model_name | [string](#string) | optional | Optional. The name of your customize language model you want to use. More details at: <a href="https://docs.aws.amazon.com/transcribe/latest/dg/custom-language-models.html">https://docs.aws.amazon.com/transcribe/latest/dg/custom-language-models.html</a> |
| vocabulary_name | [string](#string) | optional | Optional. The name of your customize vocabulary you want to use. More details at: <a href="https://docs.aws.amazon.com/transcribe/latest/dg/custom-vocabulary.html">https://docs.aws.amazon.com/transcribe/latest/dg/custom-vocabulary.html</a> |






<a name="ondewo.s2t.S2tCloudProviderConfigDeepgram"></a>

### S2tCloudProviderConfigDeepgram
Configuration details specific to the Deepgram speech-to-text provider.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| punctuate | [bool](#bool) | optional | Optional. Enables or disables <code>punctuate</code> feature of Deepgram to add punctuations to the resulted transcript. More details at: <a href="https://developers.deepgram.com/docs/punctuation">https://developers.deepgram.com/docs/punctuation</a> |
| smart_format | [bool](#bool) | optional | Optional. Enables or disables <code>smart_format</code> feature of Deepgram transcription result to improve readability. More details at: <a href="https://developers.deepgram.com/docs/smart-format">https://developers.deepgram.com/docs/smart-format</a> |
| numerals | [bool](#bool) | optional | Optional. Enables or disables <code>numerals</code> feature of Deepgram to convert numbers to numeric form in the resulted transcript. More details at: <a href="https://developers.deepgram.com/docs/numerals">https://developers.deepgram.com/docs/numerals</a> |
| measurements | [bool](#bool) | optional | Optional. Enables or disables <code>measurements</code> feature of Deepgram to convert measurement units (i.e. Kilogram) to abbreviated form (i.e. Kg) in the resulted transcript. More details at: <a href="https://developers.deepgram.com/docs/measurements">https://developers.deepgram.com/docs/measurements</a> |
| dictation | [bool](#bool) | optional | Optional. Enables or disables <code>dictation</code> feature of Deepgram to convert spoken dictation commands into their corresponding punctuation marks. More details at: <a href="https://developers.deepgram.com/docs/dictation">https://developers.deepgram.com/docs/dictation</a> |






<a name="ondewo.s2t.S2tCloudProviderConfigGoogle"></a>

### S2tCloudProviderConfigGoogle
Configuration details specific to the Google speech-to-text provider.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| enable_automatic_punctuation | [bool](#bool) | optional | Optional. Enables or disables <code>automatic_punctuation</code> feature of Google s2t to add punctuations to the resulted transcript. More details at: <a href="https://cloud.google.com/speech-to-text/docs/automatic-punctuation">https://cloud.google.com/speech-to-text/docs/automatic-punctuation</a> |
| enable_word_time_offsets | [bool](#bool) | optional | Optional. Enables or disables <code>word_time_offsets</code> feature of Google s2t to add word-level timestamps (time-offset) to the resulted transcript. More details at: <a href="https://cloud.google.com/speech-to-text/docs/async-time-offsets">https://cloud.google.com/speech-to-text/docs/async-time-offsets</a> |
| enable_word_confidence | [bool](#bool) | optional | Optional. Enables or disables <code>word_confidence</code> feature of Google s2t to add word-level confidence scores to the resulted transcript. More details at: <a href="https://cloud.google.com/speech-to-text/docs/word-confidence">https://cloud.google.com/speech-to-text/docs/word-confidence</a> |
| transcript_normalization | [bool](#bool) | optional | Optional. Enables or disables <code>transcript_normalization</code> feature of Google s2t to automatically replace parts of the transcript with phrases of your choosing. More details at: <a href="https://cloud.google.com/speech-to-text/v2/docs/reference/rpc/google.cloud.speech.v2#transcriptnormalization">https://cloud.google.com/speech-to-text/v2/docs/reference/rpc/google.cloud.speech.v2#transcriptnormalization</a> |
| max_alternatives | [int32](#int32) | optional | Optional. Maximum number of recognition hypotheses to be returned, may be returned fewer than <code>max_alternatives</code>. Valid values are 0-30. A value of 0 or 1 will return a maximum of one. If omitted, will return a maximum of one. |






<a name="ondewo.s2t.S2tCloudProviderConfigMicrosoft"></a>

### S2tCloudProviderConfigMicrosoft
Configuration details specific to the Microsoft Azure speech-to-text provider.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| use_fast_transcription_api | [bool](#bool) | optional | Optional. Enables or disables the Microsoft Azure fast transcription API. It is faster than SDK but is in preview version. More details at: <a href="https://learn.microsoft.com/en-us/azure/ai-services/speech-service/fast-transcription-create">https://learn.microsoft.com/en-us/azure/ai-services/speech-service/fast-transcription-create</a> |
| use_detailed_output_format | [bool](#bool) | optional | Optional. Enables or disables the <code>detailed</code> format for the result of Microsoft Azure s2t service to add timestamps and confidences to the resulted transcript. |






<a name="ondewo.s2t.S2tCloudServiceAmazon"></a>

### S2tCloudServiceAmazon
S2tCloudServiceAmazon message contains settings for the Amazon web service Cloud service inference.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| language | [string](#string) |  | Language of the audio to transcribe by Amazon web service s2t cloud service. It should be 4-letter language code (BCP-47) e.g. &apos;en-US&apos; or &apos;de-DE&apos;. |
| streaming_available | [bool](#bool) |  | Specifies if streaming mode of Amazon web service speech to text is available for the selected language, otherwise batch mode transcription is used. See the list of languages and available transcription modes at: <a href="https://docs.aws.amazon.com/transcribe/latest/dg/supported-languages.html">https://docs.aws.amazon.com/transcribe/latest/dg/supported-languages.html</a> |
| enable_partial_results_stabilization | [bool](#bool) |  | Enables or disables <code>partial_results_stabilization</code> feature. More details at: <a href="https://docs.aws.amazon.com/transcribe/latest/dg/streaming-partial-results.html#streaming-partial-result-stabilization">https://docs.aws.amazon.com/transcribe/latest/dg/streaming-partial-results.html#streaming-partial-result-stabilization</a> |
| partial_results_stability | [string](#string) |  | You can use this field to set the stability level of the transcription results. A higher stability level means that the transcription results are less likely to change. Higher stability levels can come with lower overall transcription accuracy. Defaults to &quot;high&quot; if not set explicitly. |
| language_model_name | [string](#string) |  | The name of your customize language model you want to use. More details at: <a href="https://docs.aws.amazon.com/transcribe/latest/dg/custom-language-models.html">https://docs.aws.amazon.com/transcribe/latest/dg/custom-language-models.html</a> |
| vocabulary_name | [string](#string) |  | The name of your customize vocabulary you want to use. More details at: <a href="https://docs.aws.amazon.com/transcribe/latest/dg/custom-vocabulary.html">https://docs.aws.amazon.com/transcribe/latest/dg/custom-vocabulary.html</a> |






<a name="ondewo.s2t.S2tCloudServiceDeepgram"></a>

### S2tCloudServiceDeepgram
S2tCloudServiceDeepgram message contains settings for the Deepgram Cloud service inference.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| model_name | [string](#string) |  | Model name from one of the speech-to-text models provided by Deepgram for the desired use-case. Provided model names and details at: <a href="https://developers.deepgram.com/docs/model">https://developers.deepgram.com/docs/model</a> |
| language | [string](#string) |  | Language of the audio to transcribe by Deepgram s2t cloud service. It should be 4-letter language code (BCP-47) e.g. &apos;en-US&apos; or &apos;de-DE&apos;. |
| punctuate | [bool](#bool) |  | Enables or disables <code>punctuate</code> feature of Deepgram to add punctuations to the resulted transcript. More details at: <a href="https://developers.deepgram.com/docs/punctuation">https://developers.deepgram.com/docs/punctuation</a> |
| smart_format | [bool](#bool) |  | Enables or disables <code>smart_format</code> feature of Deepgram transcription result to improve readability. More details at: <a href="https://developers.deepgram.com/docs/smart-format">https://developers.deepgram.com/docs/smart-format</a> |
| numerals | [bool](#bool) |  | Enables or disables <code>numerals</code> feature of Deepgram to convert numbers to numeric form in the resulted transcript. More details at: <a href="https://developers.deepgram.com/docs/numerals">https://developers.deepgram.com/docs/numerals</a> |
| measurements | [bool](#bool) |  | Enables or disables <code>measurements</code> feature of Deepgram to convert measurement units (i.e. Kilogram) to abbreviated form (i.e. Kg) in the resulted transcript. More details at: <a href="https://developers.deepgram.com/docs/measurements">https://developers.deepgram.com/docs/measurements</a> |
| dictation | [bool](#bool) |  | Enables or disables <code>dictation</code> feature of Deepgram to convert spoken dictation commands into their corresponding punctuation marks. More details at: <a href="https://developers.deepgram.com/docs/dictation">https://developers.deepgram.com/docs/dictation</a> |






<a name="ondewo.s2t.S2tCloudServiceGoogle"></a>

### S2tCloudServiceGoogle
S2tCloudServiceGoogle message contains settings for the Google Cloud service inference.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| model_name | [string](#string) |  | Model name from one of the speech-to-text models provided by Google for the desired use-case. Provided model names and details at: <a href="https://cloud.google.com/speech-to-text/docs/transcription-model">https://cloud.google.com/speech-to-text/docs/transcription-model</a> |
| language | [string](#string) |  | Language of the audio to transcribe by Google s2t cloud service. It should be 4-letter language code (BCP-47) e.g. &apos;en-US&apos; or &apos;de-DE&apos;. |
| enable_automatic_punctuation | [bool](#bool) |  | Enables or disables <code>automatic_punctuation</code> feature of Google s2t to add punctuations to the resulted transcript. More details at: <a href="https://cloud.google.com/speech-to-text/docs/automatic-punctuation">https://cloud.google.com/speech-to-text/docs/automatic-punctuation</a> |
| enable_word_time_offsets | [bool](#bool) |  | Enables or disables <code>word_time_offsets</code> feature of Google s2t to add word-level timestamps (time-offsets) to the resulted transcript. More details at: <a href="https://cloud.google.com/speech-to-text/docs/async-time-offsets">https://cloud.google.com/speech-to-text/docs/async-time-offsets</a> |
| enable_word_confidence | [bool](#bool) |  | Enables or disables <code>word_confidence</code> feature of Google s2t to add word-level confidence scores to the resulted transcript. More details at: <a href="https://cloud.google.com/speech-to-text/docs/word-confidence">https://cloud.google.com/speech-to-text/docs/word-confidence</a> |
| transcript_normalization | [bool](#bool) |  | Enables or disables <code>transcript_normalization</code> feature of Google s2t to automatically replace parts of the transcript with phrases of your choosing. More details at: <a href="https://cloud.google.com/speech-to-text/v2/docs/reference/rpc/google.cloud.speech.v2#transcriptnormalization">https://cloud.google.com/speech-to-text/v2/docs/reference/rpc/google.cloud.speech.v2#transcriptnormalization</a> |
| max_alternatives | [int32](#int32) |  | Maximum number of recognition hypotheses to be returned. The server may return fewer than <code>max_alternatives</code>. Valid values are 0-30. A value of 0 or 1 will return a maximum of one. If omitted, will return a maximum of one. |






<a name="ondewo.s2t.S2tCloudServiceMicrosoft"></a>

### S2tCloudServiceMicrosoft
S2tCloudServiceMicrosoft message contains settings for the Microsoft Azure Cloud service inference.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| language | [string](#string) |  | Language of the audio to transcribe by Microsoft Azure s2t cloud service. It should be 4-letter language code (BCP-47) e.g. &apos;en-US&apos; or &apos;de-DE&apos;. |
| use_fast_transcription_api | [bool](#bool) |  | Enables or disables the Microsoft Azure fast transcription API. It is faster than SDK but is in preview version. More details at: <a href="https://learn.microsoft.com/en-us/azure/ai-services/speech-service/fast-transcription-create">https://learn.microsoft.com/en-us/azure/ai-services/speech-service/fast-transcription-create</a> |
| use_detailed_output_format | [bool](#bool) |  | Enables or disables the <code>detailed</code> format for the result of Microsoft Azure s2t service to add timestamps and confidences to the resulted transcript. |






<a name="ondewo.s2t.S2tDescription"></a>

### S2tDescription
S2tDescription contains descriptive information about the speech-to-text pipeline.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| language | [string](#string) |  | Language of the speech-to-text system. |
| pipeline_owner | [string](#string) |  | Owner of the pipeline. |
| domain | [string](#string) |  | Domain of the speech-to-text system. |
| comments | [string](#string) |  | Comments about the system. |






<a name="ondewo.s2t.S2tGetServiceInfoResponse"></a>

### S2tGetServiceInfoResponse
S2tGetServiceInfoResponse is used to return version information about the speech-to-text service.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| version | [string](#string) |  | Version number based on semantic versioning, e.g. &quot;4.2.0&quot;. |






<a name="ondewo.s2t.S2tInference"></a>

### S2tInference
S2tInference contains information about inference models used in the speech-to-text pipeline.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| acoustic_models | [AcousticModels](#ondewo.s2t.AcousticModels) |  | Configuration for the acoustic models. |
| language_models | [LanguageModels](#ondewo.s2t.LanguageModels) |  | Configuration for the language models. |
| inference_backend | [InferenceBackend](#ondewo.s2t.InferenceBackend) |  | Configuration for the inference backend. |






<a name="ondewo.s2t.S2tLlmPostProcessing"></a>

### S2tLlmPostProcessing
S2tLlmPostProcessing contains configuration for the speech-to-text postprocessing with LLM.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| s2t_llm_post_processing_openai_options | [OpenaiLlmOptions](#ondewo.s2t.OpenaiLlmOptions) | optional | Optional. Configuration options for the OpenAI client used for post-processing. |
| s2t_llm_post_processing_system_prompt | [string](#string) | optional | Optional. System prompt used to guide the LLM model for post-processing. |
| s2t_llm_post_processing_ending_prompt | [string](#string) | optional | Optional. Ending prompt appended to the accumulated prompts of the active post-processing tasks. |
| s2t_llm_post_processing_casing_options | [S2tLlmPostProcessingSubTaskOptions](#ondewo.s2t.S2tLlmPostProcessingSubTaskOptions) | optional | Optional. Configuration of the options to casing task in LLM post-processing. |
| s2t_llm_post_processing_punctuation_options | [S2tLlmPostProcessingSubTaskOptions](#ondewo.s2t.S2tLlmPostProcessingSubTaskOptions) | optional | Optional. Configuration of the options to punctuation task in LLM post-processing. |
| s2t_llm_post_processing_spelling_correction_options | [S2tLlmPostProcessingSubTaskOptions](#ondewo.s2t.S2tLlmPostProcessingSubTaskOptions) | optional | Optional. Configuration of the options to spelling-correction task in LLM post-processing. |
| s2t_llm_post_processing_semantic_correction_options | [S2tLlmPostProcessingSubTaskOptions](#ondewo.s2t.S2tLlmPostProcessingSubTaskOptions) | optional | Optional. Configuration of the options to semantic-correction task in LLM post-processing. |
| s2t_llm_post_processing_translation_options | [S2tLlmPostProcessingTranslationOptions](#ondewo.s2t.S2tLlmPostProcessingTranslationOptions) | optional | Optional. Configuration of the options to translation task in LLM post-processing. |
| s2t_llm_post_processing_inverse_normalization_options | [S2tLlmPostProcessingInverseNormalizationOptions](#ondewo.s2t.S2tLlmPostProcessingInverseNormalizationOptions) | optional | Optional. Configuration of the options to inverse-normalization task in LLM post-processing. |
| s2t_llm_post_processing_normalization_options | [S2tLlmPostProcessingNormalizationOptions](#ondewo.s2t.S2tLlmPostProcessingNormalizationOptions) | optional | Optional. Configuration of the options to normalization task in LLM post-processing. |
| s2t_llm_post_processing_summarization_options | [S2tLlmPostProcessingSummarizationOptions](#ondewo.s2t.S2tLlmPostProcessingSummarizationOptions) | optional | Optional. Configuration of the options to summarization task in LLM post-processing. |
| s2t_llm_post_processing_user_prompt_options | [S2tLlmPostProcessingSubTaskOptions](#ondewo.s2t.S2tLlmPostProcessingSubTaskOptions) | optional | Optional. Configuration of the options to user-prompt task in LLM post-processing. |






<a name="ondewo.s2t.S2tLlmPostProcessingInverseNormalizationOptions"></a>

### S2tLlmPostProcessingInverseNormalizationOptions
Configuration of the options to inverse-normalization task in LLM post-processing.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| active | [bool](#bool) | optional | Optional. Indicates if the inverse-normalization task of LLM post-processing is active. |
| email | [S2tLlmPostProcessingSubTaskOptions](#ondewo.s2t.S2tLlmPostProcessingSubTaskOptions) | optional | Optional. Configuration of the inverse-normalization of email address sub-task. |
| phone_number | [S2tLlmPostProcessingSubTaskOptions](#ondewo.s2t.S2tLlmPostProcessingSubTaskOptions) | optional | Optional. Configuration of the inverse-normalization of phone number sub-task. |
| date_and_time | [S2tLlmPostProcessingSubTaskOptions](#ondewo.s2t.S2tLlmPostProcessingSubTaskOptions) | optional | Optional. Configuration of the inverse-normalization of date and time sub-task. |
| credit_card_number | [S2tLlmPostProcessingSubTaskOptions](#ondewo.s2t.S2tLlmPostProcessingSubTaskOptions) | optional | Optional. Configuration of the inverse-normalization of credit card number sub-task. |
| social_security_number | [S2tLlmPostProcessingSubTaskOptions](#ondewo.s2t.S2tLlmPostProcessingSubTaskOptions) | optional | Optional. Configuration of the inverse-normalization of social security number sub-task. |
| time_zone | [S2tLlmPostProcessingSubTaskOptions](#ondewo.s2t.S2tLlmPostProcessingSubTaskOptions) | optional | Optional. Configuration of the inverse-normalization of time zone sub-task. |






<a name="ondewo.s2t.S2tLlmPostProcessingNormalizationOptions"></a>

### S2tLlmPostProcessingNormalizationOptions
Configuration of the options to normalization task in LLM post-processing.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| active | [bool](#bool) | optional | Optional. Indicates if the normalization task of LLM post-processing is active. |
| email | [S2tLlmPostProcessingSubTaskOptions](#ondewo.s2t.S2tLlmPostProcessingSubTaskOptions) | optional | Optional. Configuration of the normalization of email address sub-task. |
| phone_number | [S2tLlmPostProcessingSubTaskOptions](#ondewo.s2t.S2tLlmPostProcessingSubTaskOptions) | optional | Optional. Configuration of the normalization of phone number sub-task. |
| date_and_time | [S2tLlmPostProcessingSubTaskOptions](#ondewo.s2t.S2tLlmPostProcessingSubTaskOptions) | optional | Optional. Configuration of the normalization of date and time sub-task. |
| credit_card_number | [S2tLlmPostProcessingSubTaskOptions](#ondewo.s2t.S2tLlmPostProcessingSubTaskOptions) | optional | Optional. Configuration of the normalization of credit card number sub-task. |
| social_security_number | [S2tLlmPostProcessingSubTaskOptions](#ondewo.s2t.S2tLlmPostProcessingSubTaskOptions) | optional | Optional. Configuration of the normalization of social security number sub-task. |
| time_zone | [S2tLlmPostProcessingSubTaskOptions](#ondewo.s2t.S2tLlmPostProcessingSubTaskOptions) | optional | Optional. Configuration of the normalization of time zone sub-task. |






<a name="ondewo.s2t.S2tLlmPostProcessingSubTaskOptions"></a>

### S2tLlmPostProcessingSubTaskOptions
Common configuration for an individual LLM post-processing sub-task (e.g. email, phone number, date and time, credit card number, social security number, time zone). Used by both normalization and inverse-normalization tasks.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| active | [bool](#bool) | optional | Optional. Indicates if this sub-task is active. |
| prompt | [string](#string) | optional | Optional. Custom prompt to guide the LLM for this sub-task. Overrides the default prompt when set. |






<a name="ondewo.s2t.S2tLlmPostProcessingSummarizationOptions"></a>

### S2tLlmPostProcessingSummarizationOptions
Configuration of the options to summarization task in LLM post-processing.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| active | [bool](#bool) | optional | Optional. Indicates if the summarization task of LLM post-processing is active. |
| prompt | [string](#string) | optional | Optional. Custom prompt to guide the LLM for summarization. Overrides the default prompt when set. |
| min_chars | [int32](#int32) | optional | Optional. Minimum number of characters of the summary generated in summarization task of LLM post-processing. |
| max_chars | [int32](#int32) | optional | Optional. Maximum number of characters of the summary generated in summarization task of LLM post-processing. |






<a name="ondewo.s2t.S2tLlmPostProcessingTranslationOptions"></a>

### S2tLlmPostProcessingTranslationOptions
Configuration of the options to translation task in LLM post-processing.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| active | [bool](#bool) | optional | Optional. Indicates if the translation task of LLM post-processing is active. |
| language | [string](#string) | optional | Optional. Target language of the translation task of LLM post-processing. |
| prompt | [string](#string) | optional | Optional. Custom prompt to guide the LLM for translation. Overrides the default prompt when set. |






<a name="ondewo.s2t.S2tNormalization"></a>

### S2tNormalization
S2tNormalization contains configuration for the speech-to-text normalization.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| language | [string](#string) |  | Language for normalization of transcriptions. |
| pipeline | [string](#string) | repeated | List of names of active normalizations. |






<a name="ondewo.s2t.S2tPipelineId"></a>

### S2tPipelineId
The pipeline id for a specific pipeline configuration


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| id | [string](#string) |  | id of the model that will generate audio |






<a name="ondewo.s2t.Silero"></a>

### Silero
Silero contains configuration for the Silero voice activity detection model.

Unlike <code>Pyannote</code>, Silero is configured with its own parameters rather than <code>(min_duration_on, min_duration_off)</code>. They carry exactly the meaning they have upstream in <code>get_speech_timestamps</code> / <code>VADIterator</code>.

Library: <a href="https://github.com/snakers4/silero-vad">silero-vad</a>


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| model_name | [string](#string) |  | Full name of the Silero model. |
| min_audio_size | [int64](#int64) |  | Minimum audio size for processing. |
| threshold | [float](#float) | optional | Speech probability, in [0, 1], above which a frame counts as speech. A run of speech ends at the hysteresis threshold <code>threshold - 0.15</code>, as it does upstream, so this sets both the onset and - through that offset - the release point. Optional, and explicitly so: 0 is a legitimate value here, and without presence tracking it would be indistinguishable from an unset field and silently replaced by the default. |
| min_speech_duration_ms | [float](#float) | optional | Speech runs shorter than this many milliseconds are discarded. A run still open at the end of the buffer is kept regardless, since more audio may extend it. Optional for the same reason as <code>threshold</code>: 0 means &apos;discard nothing&apos;. |
| min_silence_duration_ms | [float](#float) | optional | Silence, in milliseconds, that must follow the last speech before an utterance is declared to have ended. Optional for the same reason as <code>threshold</code>: 0 means &apos;end the utterance as soon as the speech stops&apos;. |
| speech_pad_ms | [float](#float) | optional | Padding, in milliseconds, added on each side of the detected boundary. Optional for the same reason as <code>threshold</code>: 0 means &apos;no padding&apos;. |
| triton_server_host | [string](#string) |  | Host name of triton inference server that serves the Silero model |
| triton_server_port | [int64](#int64) |  | Port number of triton inference server that serves the Silero model |






<a name="ondewo.s2t.Speech2TextConfig"></a>

### Speech2TextConfig
Speech2TextConfig is a configuration message for the speech-to-text pipeline


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| id | [string](#string) |  | Unique identifier for the configuration. |
| description | [S2tDescription](#ondewo.s2t.S2tDescription) |  | Description of the speech-to-text system. |
| active | [bool](#bool) |  | Indicates if the configuration is active. |
| inference | [S2tInference](#ondewo.s2t.S2tInference) |  | Configuration for inference models. |
| streaming_server | [StreamingServer](#ondewo.s2t.StreamingServer) |  | Configuration for the streaming server. |
| voice_activity_detection | [VoiceActivityDetection](#ondewo.s2t.VoiceActivityDetection) |  | Configuration for voice activity detection. |
| post_processing | [PostProcessing](#ondewo.s2t.PostProcessing) |  | Configuration for post-processing. |
| logging | [Logging](#ondewo.s2t.Logging) |  | Configuration for logging. |






<a name="ondewo.s2t.StreamingServer"></a>

### StreamingServer
StreamingServer contains information about the streaming server.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| host | [string](#string) |  | Hostname of the streaming server. |
| port | [int64](#int64) |  | Port number of the streaming server. |
| output_style | [string](#string) |  | Output style for the streaming server. |
| streaming_speech_recognition | [StreamingSpeechRecognition](#ondewo.s2t.StreamingSpeechRecognition) |  | Configuration for streaming speech recognition. |






<a name="ondewo.s2t.StreamingSpeechRecognition"></a>

### StreamingSpeechRecognition
StreamingSpeechRecognition contains information about streaming speech recognition settings.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| transcribe_not_final | [bool](#bool) | optional | Indicates whether to transcribe non-final results for every stream of this pipeline. Unset: the server default, which is now <code>true</code>; an explicit <code>false</code> opts the pipeline out of non-final results. A request's <code>UtteranceDetectionOptions.transcribe_not_final</code> overrides it. Declared <code>optional</code> (same field number, wire-compatible) so an explicit <code>false</code> can be told apart from unset. |
| decoding_method | [string](#string) |  | Decoding method for speech recognition. |
| sampling_rate | [int64](#int64) |  | Sampling rate for audio input. |
| min_audio_chunk_size | [int64](#int64) |  | Minimum audio chunk size for processing. |
| next_chunk_timeout | [float](#float) |  | Timeout between audio chunks; if exceeded, the stream will be stopped. |
| turn_detection | [TurnDetectionOptions](#ondewo.s2t.TurnDetectionOptions) |  | Configuration of the options to turn-detection in utterances |
| transcribe_not_final_period_seconds | [float](#float) | optional | Optional. The minimum new audio, in seconds, between two non-final transcriptions of an utterance (the partial-transcription cadence) for every stream of this pipeline. Overrides the server setting <code>ONDEWO_S2T_INFERENCE_SLIDING_PERIOD_OF_TRANSCRIPT</code>; a request's <code>UtteranceDetectionOptions.transcribe_not_final_period_seconds</code> overrides it. Allowed: (0, 5]; the effective cadence is rounded up to whole <code>min_audio_chunk_size</code> chunks. Unset: the server setting. |






<a name="ondewo.s2t.SymSpell"></a>

### SymSpell
SymSpell contains configuration for the SymSpell spelling correction.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| dict_path | [string](#string) |  | Path to the dictionary used by symspell |
| max_dictionary_edit_distance | [int64](#int64) |  | The maximal edit-distance to consider for spelling correction (affects performance - bigger number takes longer to process!) |
| prefix_length | [int64](#int64) |  | The length (number of characters) of the prefix to consider for filtering |






<a name="ondewo.s2t.TrainUserLanguageModelRequest"></a>

### TrainUserLanguageModelRequest
TrainUserLanguageModelRequest is used to request the training of a user-specific language model.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| language_model_name | [string](#string) |  | Name of the language model to train. Example: &quot;user_lm_1&quot; |
| order | [int64](#int64) |  | Order n of the ngram. Example: 3 (for trigram model) |






<a name="ondewo.s2t.TranscribeFileRequest"></a>

### TranscribeFileRequest
A request to transcribe an audio file


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| audio_file | [bytes](#bytes) |  | wav file to transcribe |
| config | [TranscribeRequestConfig](#ondewo.s2t.TranscribeRequestConfig) |  | The configuration to override the default configuration |






<a name="ondewo.s2t.TranscribeFileResponse"></a>

### TranscribeFileResponse
The response message for a transcribe file request


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| transcriptions | [Transcription](#ondewo.s2t.Transcription) | repeated | List of transcriptions with confidence level |
| time | [float](#float) |  | The time the transcription took |
| audio_uuid | [string](#string) |  | id of the transcribed audio file |
| processing_metrics | [ProcessingMetrics](#ondewo.s2t.ProcessingMetrics) |  | What the server's processing steps measured and decided for this file: every step of the request. Sent only when the request set <code>TranscriptionReturnOptions.return_processing_metrics</code>; unset otherwise. |






<a name="ondewo.s2t.TranscribeRequestConfig"></a>

### TranscribeRequestConfig
Configuration for a request to transcribe audio


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| s2t_pipeline_id | [string](#string) |  | Required. id of the pipeline (model setup) that will generate audio |
| decoding | [Decoding](#ondewo.s2t.Decoding) |  | Optional. decoding type |
| language_model_name | [string](#string) |  | Name of the language model |
| post_processing | [PostProcessingOptions](#ondewo.s2t.PostProcessingOptions) |  | The postprocessing options |
| utterance_detection | [UtteranceDetectionOptions](#ondewo.s2t.UtteranceDetectionOptions) |  | The utterance detection options |
| pyannote | [Pyannote](#ondewo.s2t.Pyannote) |  | Voice activity detection with pyannote. Applies when the voice activity detection of the pipeline is Pyannote. On a pipeline whose voice activity detection is Silero the server ignores these options (it logs a warning) and keeps the pipeline&apos;s Silero settings: send <code>silero</code> there. |
| silero | [Silero](#ondewo.s2t.Silero) |  | Voice activity detection with silero. Applies when the voice activity detection of the pipeline is Silero (e.g. the native nemotron streaming pipelines). Each field that is set overrides the pipeline value for this request, an unset optional field keeps the pipeline value: <code>threshold</code> (in [0, 1]), <code>min_speech_duration_ms</code>, <code>min_silence_duration_ms</code> and <code>speech_pad_ms</code> (each &gt;= 0); a value out of range is refused (INVALID_ARGUMENT). <code>min_silence_duration_ms</code> also sets the silence after which the server ends an utterance and the lower bound of the hold after a turn judged not finished, as <code>Pyannote.min_duration_off</code> does on a Pyannote pipeline. <code>model_name</code>, <code>min_audio_size</code>, <code>triton_server_host</code> and <code>triton_server_port</code> are not read from a request: the pipeline&apos;s are used. On a pipeline whose voice activity detection is Pyannote these options are refused (INVALID_ARGUMENT): send <code>pyannote</code> there. |
| return_options | [TranscriptionReturnOptions](#ondewo.s2t.TranscriptionReturnOptions) |  | The transcribe return options |
| language | [string](#string) | optional | Optional. Specify language of transcription to return. For a multilingual acoustic model the language of the audio: a locale such as &apos;de-DE&apos; (nemotron-3.5-asr-streaming: one of its 40 locales, or a bare code such as &apos;de&apos;). Nemotron also takes &apos;auto&apos;: the model detects the language itself and every transcription returns it in <code>Transcription.detected_language</code>. Unset: the language of the pipeline. A language the acoustic model does not support is refused (INVALID_ARGUMENT). |
| task | [string](#string) | optional | Optional. Specify task of s2t model, e.g. &apos;transcribe&apos; and &apos;translate&apos; |
| s2t_service_config | [google.protobuf.Struct](#google.protobuf.Struct) | optional | Optional. <code>s2t_service_config</code> provides the configuration of the service such as API key, bearer tokens, JWT, and other header information as key value pairs, e.g., <pre><code>MY_API_KEY=&apos;LKJDIFe244LKJOI&apos;</code></pre> For Amazon S2T service, the following arguments should be passed in form of a dict: <ul> <li><code>aws_access_key_id</code> (required) Access key id to access Amazon Web Service.</li> <li><code>aws_secret_access_key</code> (required) Secret access key to access Amazon Web Service.</li> <li><code>region</code> (required) Region name of Amazon Server.</li> </ul> Example: <code>s2t_config_service={&apos;aws_access_key_id&apos;: &apos;YOUR_AWS_ACCESS_KEY_ID&apos;, &apos;aws_secret_access_key&apos;: &apos;YOUR_AWS_SECRET_ACCESS_KEY&apos;, &apos;region&apos;: &apos;YOUR_AMAZON_SERVER_REGION_NAME&apos;}</code> For Deepgram S2T service, the following argument should be passed in form of a dict: <ul> <li><code>api_key</code> (required) API key of Deepgram account to access Deepgram S2T service.</li> </ul> Example: <code>s2t_config_service={&apos;api_key&apos;: &apos;YOUR_DEEPGRAM_API_KEY&apos;}</code> <br> For Google cloud S2T service, the following arguments should be passed in form of a dict: <ul> <li><code>api_key</code> (required) API key of Google cloud to access its S2T service.</li> <li><code>api_endpoint</code> (optional) Regional API endpoint of Google cloud S2T service. (Defaults to &apos;eu-speech.googleapis.com&apos;)</li> </ul> Example: <code>s2t_config_service={&apos;api_key&apos;: &apos;YOUR_GOOGLE_CLOUD_API_KEY&apos;, &apos;api_endpoint&apos;: &apos;YOUR_GOOGLE_CLOUD_API_ENDPOINT&apos;}</code> For Microsoft Azure S2T service, the following arguments should be passed in form of a dict: <ul> <li><code>subscription_key</code> (required) Subscription key to access Microsoft Azure Service.</li> <li><code>region</code> (required) Region name of Microsoft Azure Server.</li> </ul> Example: <code>s2t_config_service={&apos;subscription_key&apos;: &apos;YOUR_MICROSOFT_AZURE_SUBSCRIPTION_KEY&apos;, &apos;region&apos;: &apos;YOUR_MICROSOFT_AZURE_SERVER_REGION_NAME&apos;}</code> Note: ondewo-s2t will raise an error if you don&apos;t pass any of the required arguments above. |
| s2t_cloud_provider_config | [S2tCloudProviderConfig](#ondewo.s2t.S2tCloudProviderConfig) | optional | Optional. Defines the cloud provider&apos;s specific configuration for using speech to text cloud services. The default value is None. |
| acoustic_model_lookahead | [int64](#int64) | optional | Optional. The lookahead of a streaming acoustic model: its right attention context in encoder frames, which sets the size of the audio chunk the model needs before it emits text, and so its latency (the larger, the more accurate). nemotron-3.5-asr-streaming (pipelines of acoustic model type <code>nemotron_streaming</code>, and type <code>parakeet</code> pipelines served by a nemotron Triton model) has 80 ms frames and supports 0 (80 ms chunk), 1 (160 ms), 3 (320 ms), 6 (560 ms) and 13 (1120 ms). Unset: the lookahead of the pipeline. A value the acoustic model does not support, or any value for an acoustic model without a lookahead, is refused (INVALID_ARGUMENT). Not to be confused with <code>UtteranceDetectionOptions.min_audio_chunk_size</code>, the cadence at which the server processes the audio of a stream. |






<a name="ondewo.s2t.TranscribeStreamRequest"></a>

### TranscribeStreamRequest
Request to transcribe an audio stream


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| audio_chunk | [bytes](#bytes) |  | wav file to transcribe |
| end_of_stream | [bool](#bool) |  | if it's the final chunk of the stream |
| config | [TranscribeRequestConfig](#ondewo.s2t.TranscribeRequestConfig) |  | The configuration to override the default configuration |
| mute_audio | [bool](#bool) |  | Whether or not to mute the audio signal. Defaults to false. |






<a name="ondewo.s2t.TranscribeStreamResponse"></a>

### TranscribeStreamResponse
The response message of a stream transcription


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| transcriptions | [Transcription](#ondewo.s2t.Transcription) | repeated | List of transcriptions with confidence level |
| time | [float](#float) |  | The time the transcription took |
| final | [bool](#bool) |  | Whether or not this transcription is final (transcribed texts might change if transcription is started before the end of an utterance). |
| return_audio | [bool](#bool) |  | is audio bytes of the utterance in response |
| audio | [bytes](#bytes) |  | audio bytes of the transcribed utterance |
| utterance_start | [bool](#bool) |  | is it a start of the utterance |
| audio_uuid | [string](#string) |  | id of the transcribed audio file |
| end_of_speech_candidate | [bool](#bool) |  | Whether this response is an end-of-speech candidate. Sent only when the request set <code>TranscriptionReturnOptions.return_end_of_speech_candidate</code>, only under server-side turn detection, and only on the chunk where the server found the end of the caller's speech and its turn detector held the utterance open (not finished, an uncertain hold band, or the minimum endpointing delay), so the final may follow seconds later. Not sent without turn detection, when the detector judges the turn finished (the final is then sent on that same chunk), or while the utterance has no text yet. Never set on a final. At most once per pause: if the caller resumes speaking and pauses again, the next pause may send another one. With non-final results on, it is a FLAG on the non-final response the server sends for that chunk anyway, so it is an ordinary partial plus the hint, not an extra response; with non-final results off, the server sends one non-final response carrying the current text in <code>transcriptions</code>. It is a hint, not a commit: the utterance's final still follows, or the utterance continues if the caller resumes, and the final text may differ. Always false otherwise. |
| turn_decision | [TurnDecision](#ondewo.s2t.TurnDecision) |  | The server's decision about the caller's turn on this chunk. Sent only when the request set <code>TranscriptionReturnOptions.return_turn_decisions</code>: on every final, saying why the utterance ended, and on every chunk where the turn detector kept the utterance open (not finished, no verdict, the dictation guard, a hold), including each new verdict of a detector that is asked again while the utterance is held. With non-final results on it rides on the response the server sends for that chunk anyway; where the chunk would send nothing, one non-final response carries it with the text so far in <code>transcriptions</code>. Unset otherwise. |
| processing_metrics | [ProcessingMetrics](#ondewo.s2t.ProcessingMetrics) |  | What the server's processing steps measured and decided for this response. Sent only when the request set <code>TranscriptionReturnOptions.return_processing_metrics</code>, on every response of the stream. A non-final response carries the steps recorded since the previous response; a final carries every step of its utterance, i.e. every step since the previous final, including those already sent on the utterance's non-final responses, so a final alone describes its utterance completely. Steps of chunks that sent no response (silence between utterances, a buffered chunk) are carried by the next response. Unset otherwise. (Field 10 is <code>turn_decision</code> of ondewo-s2t-api 7.7.0.) |
| config | [TranscribeRequestConfig](#ondewo.s2t.TranscribeRequestConfig) |  | The configuration for the transcription |






<a name="ondewo.s2t.Transcription"></a>

### Transcription
The transcription message


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| transcription | [string](#string) |  | The transcribed text |
| confidence_score | [float](#float) |  | The corresponding confidence score. The confidence estimate between 0.0 and 1.0. A higher number indicates an estimated greater likelihood that the recognized words are correct. |
| words | [WordDetail](#ondewo.s2t.WordDetail) | repeated | List of the words of transcription with their confidence scores and probable alternatives |
| alternatives | [TranscriptionAlternative](#ondewo.s2t.TranscriptionAlternative) | repeated | List of alternative transcriptions, confidence scores, words timings and alternative words |
| detected_language | [string](#string) |  | The language the acoustic model detected in the audio of this transcription, as a locale such as &apos;de-DE&apos;. Set by acoustic models that detect the language (nemotron-3.5-asr-streaming, mainly with <code>TranscribeRequestConfig.language</code> &apos;auto&apos;: the language of the last sentence it finished, after its terminal punctuation). Empty when the model detected none (e.g. no sentence finished yet in a non-final transcription) or does not detect languages. |






<a name="ondewo.s2t.TranscriptionAlternative"></a>

### TranscriptionAlternative
The alternative transcription message


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| transcript | [string](#string) |  | The alternative transcribed text |
| confidence | [float](#float) |  | The corresponding confidence score to the alternative transcript. |
| words | [WordDetail](#ondewo.s2t.WordDetail) | repeated | A list of word-specific information for each recognized word, including word timings, confidence score of the word and alternative words. |






<a name="ondewo.s2t.TranscriptionReturnOptions"></a>

### TranscriptionReturnOptions
Configuration of the return values of a transcribe request


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| return_start_of_speech | [bool](#bool) |  | should server make response indicating that the beginning of the speech was detected |
| return_audio | [bool](#bool) |  | should s2t server return audio bytes of transcribed utterance |
| return_confidence_score | [bool](#bool) |  | Whether or not to return confidence scores |
| return_alternative_transcriptions | [bool](#bool) |  | Whether or not to return alternative results from beam-search |
| return_alternative_transcriptions_nr | [int32](#int32) |  | Optional. Number of alternative transcriptions results from beam-search or greedy-search |
| return_alternative_words | [bool](#bool) |  | Whether or not to return alternative results from beam-search |
| return_alternative_words_nr | [int32](#int32) |  | Optional. Number of alternative words to results |
| return_word_timing | [bool](#bool) |  | Optional. Whether or not to return timestamps of start and end of the words. Only used in TranscribeFile. |
| return_end_of_speech_candidate | [bool](#bool) |  | Optional. Whether the server should send an end-of-speech candidate on a stream (see <code>TranscribeStreamResponse.end_of_speech_candidate</code> for what is sent and when). Only used in TranscribeStream, and only acted on under server-side turn detection. Fixed per stream, like <code>return_start_of_speech</code>: the server completes each request config from the one in effect, so a later request without <code>return_options</code> keeps it, but a later <code>return_options</code> block replaces every return option at once and must repeat this field, or the candidate stops for the rest of the stream. Defaults to false: no candidate is sent, exactly as before this field existed. |
| return_turn_decisions | [bool](#bool) |  | Optional. Whether the server reports its turn decisions on a stream (see <code>TranscribeStreamResponse.turn_decision</code> for what is sent and when): why each utterance ended, and each verdict of the turn detector that kept an utterance open. Only used in TranscribeStream. Meant for diagnosis, e.g. a test console. Fixed per stream like <code>return_end_of_speech_candidate</code>: a later <code>return_options</code> block replaces every return option at once and must repeat this field. Defaults to false: no decision is sent, exactly as before this field existed. |
| return_processing_metrics | [bool](#bool) |  | Optional. Whether the server reports what each of its processing steps measured and decided (<code>ProcessingMetrics</code>): audio pre-processing, voice activity detection, acoustic model calls, word timing, turn detection, target speaker detection, post-processing and the response itself, each with its latency, its score and threshold where the component has one, and its decision. Used in TranscribeStream (<code>TranscribeStreamResponse.processing_metrics</code>) and TranscribeFile (<code>TranscribeFileResponse.processing_metrics</code>). Meant for diagnosis and benchmarks; the server measures with timers only and makes no extra model call for it. Fixed per stream like <code>return_end_of_speech_candidate</code>: a later <code>return_options</code> block replaces every return option at once and must repeat this field. Defaults to false: no metrics are collected or sent, exactly as before this field existed. (Field 10 is <code>return_turn_decisions</code> of ondewo-s2t-api 7.7.0.) |






<a name="ondewo.s2t.TurnDecision"></a>

### TurnDecision
TurnDecision is what the server decided about the caller's turn on one chunk of a stream (see <code>TranscribeStreamResponse.turn_decision</code>): why an utterance ended, or why it was kept open.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| outcome | [TurnDecision.Outcome](#ondewo.s2t.TurnDecision.Outcome) |  | What the server decided. |
| turn_detector | [TurnDecision.TurnDetector](#ondewo.s2t.TurnDecision.TurnDetector) |  | The turn detector of the stream, also on outcomes it did not decide (e.g. <code>OUTCOME_SILENCE_LIMIT</code>). |
| end_of_turn_probability | [float](#float) | optional | The end-of-turn probability the turn detector gave on this chunk, 0 - 1. Unset when it gave none on this chunk: a chat LLM answers only yes or no, and <code>OUTCOME_NO_VERDICT</code>, <code>OUTCOME_DICTATION_GUARD</code> and a final the detector was not asked for carry none. |
| end_of_turn_probability_threshold | [float](#float) | optional | The threshold <code>end_of_turn_probability</code> was compared with. Set exactly when the probability is. |
| silence_seconds | [float](#float) |  | Seconds from the end of the caller's speech, as the voice activity detection placed it, to the end of this chunk. 0 while the caller is still speaking (e.g. <code>OUTCOME_MAX_UTTERANCE_DURATION</code>). |






<a name="ondewo.s2t.TurnDetectionChatLlmOptions"></a>

### TurnDetectionChatLlmOptions
TurnDetectionChatLlmOptions configures a chat LLM as the turn detector: the LLM is asked, with the prompts below and the transcription of the turn, whether the caller has finished.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| openai_llm_options | [OpenaiLlmOptions](#ondewo.s2t.OpenaiLlmOptions) | optional | Optional. The OpenAI-compatible endpoint and model of the chat LLM. Unset fields take the server's configured values. A <code>model</code> starting with <code>pipecat-</code> or <code>ondewo-s2t-model-</code> is refused with INVALID_ARGUMENT: those detectors have their own options. |
| system_prompt | [string](#string) | optional | Optional. System prompt that guides the LLM. Unset = the server's configured prompt. |
| user_prompt | [string](#string) | optional | Optional. User prompt that carries the turn under evaluation. Unset = the server's configured prompt. |






<a name="ondewo.s2t.TurnDetectionContextTurn"></a>

### TurnDetectionContextTurn
One turn of the conversation context of the turn detection, read only by <code>TurnDetectionEndOfUtteranceLlmOptions</code>.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| role | [TurnDetectionContextTurn.Role](#ondewo.s2t.TurnDetectionContextTurn.Role) |  | Who spoke the turn. |
| text | [string](#string) |  | The text of the turn. |






<a name="ondewo.s2t.TurnDetectionConversationContext"></a>

### TurnDetectionConversationContext
TurnDetectionConversationContext carries the latest turns of the conversation for <code>TurnDetectionEndOfUtteranceLlmOptions</code> (see <code>TurnDetectionOptions.turn_detection_conversation_context</code>). No other detector reads it.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| turn_detection_context_turns | [TurnDetectionContextTurn](#ondewo.s2t.TurnDetectionContextTurn) | repeated | The turns of the conversation, oldest first. They EXCLUDE the caller's utterance under evaluation, which the server appends itself. |






<a name="ondewo.s2t.TurnDetectionEndOfUtteranceLlmOptions"></a>

### TurnDetectionEndOfUtteranceLlmOptions
TurnDetectionEndOfUtteranceLlmOptions configures an end-of-utterance LLM (LiveKit-shaped, e.g. <code>livekit/turn-detector</code>) as the turn detector: the model scores the probability of the end-of-utterance token after the turn's transcription and, when <code>TurnDetectionOptions.turn_detection_conversation_context</code> is set, the turns before it.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| openai_llm_options | [OpenaiLlmOptions](#ondewo.s2t.OpenaiLlmOptions) | optional | Optional. The OpenAI-compatible endpoint and served model name. Unset fields take the server's configured values. |
| end_of_turn_probability_threshold | [float](#float) | optional | Optional. The end-of-utterance probability at or above which the caller is taken to have finished the turn, valid range: 0 - 1. Unset = the server's configured value (default: the threshold configured for the language of the stream). |
| turn_detection_hold_bands | [TurnDetectionHoldBands](#ondewo.s2t.TurnDetectionHoldBands) | optional | Optional. How long a turn judged finished, but only with a probability below a band's upper bound, waits for further silence before it is committed. Unset = the server's configured value (default: the bands configured for the language of the stream). A wrapper only so that "set with no bands" (a turn at or above the threshold is committed at once) means something different from "unset". |
| uncertain_min_words | [uint32](#uint32) | optional | Optional. The minimum number of words an utterance needs before a hold band may hold it; a shorter utterance judged finished is committed at once. Unset = the server's configured value (default: 3). |
| exact_probability | [bool](#bool) | optional | Optional. Whether the exact probability of the end-of-utterance token is computed instead of being read from the returned top log probabilities. Unset = the server's configured value (default: false). Requires a deployment that returns prompt log probabilities (vLLM <code>prompt_logprobs</code>); on any other deployment the probability reads 0, so every turn is judged not finished and waits for <code>TurnDetectionOptions.incomplete_max_silence_seconds</code>. |






<a name="ondewo.s2t.TurnDetectionHoldBand"></a>

### TurnDetectionHoldBand
One hold band of <code>TurnDetectionEndOfUtteranceLlmOptions</code>.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| upper_probability | [float](#float) |  | The exclusive upper bound of the end-of-utterance probabilities this band covers, valid range: 0 - 1. |
| max_silence_seconds | [float](#float) |  | Seconds of silence a turn in this band waits before it is committed, valid range: 0 - 4. The server never holds longer than <code>TurnDetectionOptions.incomplete_max_silence_seconds</code>. |






<a name="ondewo.s2t.TurnDetectionHoldBands"></a>

### TurnDetectionHoldBands
TurnDetectionHoldBands carries the hold bands of <code>TurnDetectionEndOfUtteranceLlmOptions</code>. No other detector reads them.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| turn_detection_hold_bands | [TurnDetectionHoldBand](#ondewo.s2t.TurnDetectionHoldBand) | repeated | The bands, each holding a turn judged finished with a probability below its upper bound: the first band, sorted by <code>upper_probability</code>, whose upper probability exceeds the end-of-utterance probability decides the hold. A probability above every band is finished at once. |






<a name="ondewo.s2t.TurnDetectionOndewoDeFusionOptions"></a>

### TurnDetectionOndewoDeFusionOptions
TurnDetectionOndewoDeFusionOptions configures the ONDEWO German fusion turn detector. It combines the ONDEWO German text model on vLLM, acoustic heads on Triton and signals computed from the stream into one end-of-turn probability. The Triton heads, the text model's served name and the weights file are server settings.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| openai_llm_options | [OpenaiLlmOptions](#ondewo.s2t.OpenaiLlmOptions) | optional | Optional. Addresses the vLLM deployment of the text model (<code>base_url</code>, <code>api_key</code>, <code>timeout</code>); <code>model</code> names the fusion variant, e.g. <code>ondewo-s2t-model-de-fusion-turn-detection</code>. Unset fields take the server's configured values. |
| end_of_turn_probability_threshold | [float](#float) | optional | Optional. The end-of-turn probability at or above which the caller is taken to have finished the turn, valid range: 0 - 1. Unset = the server's configured value, else the weights file's threshold. |






<a name="ondewo.s2t.TurnDetectionOndewoDeOptions"></a>

### TurnDetectionOndewoDeOptions
TurnDetectionOndewoDeOptions configures the ONDEWO German turn-detection model as the turn detector. It judges the turn from its text and word timing and is served by vLLM.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| openai_llm_options | [OpenaiLlmOptions](#ondewo.s2t.OpenaiLlmOptions) | optional | Optional. The vLLM deployment: <code>base_url</code>, <code>api_key</code> and <code>timeout</code> address it, <code>model</code> is the served model name, e.g. <code>ondewo-s2t-model-de-vad-tsd-ondewo-qwen3-0.6b</code>. Unset fields take the server's configured values. |
| end_of_turn_probability_threshold | [float](#float) | optional | Optional. The end-of-turn probability the model must reach for the caller to be taken to have finished the turn, valid range: 0 - 1. A turn below it is judged not finished and waits for <code>TurnDetectionOptions.incomplete_max_silence_seconds</code>. Unset = the server's configured value (default: 0.5). Precedence: the request config's value, then the pipeline config's value, then the server's configured value. |






<a name="ondewo.s2t.TurnDetectionOptions"></a>

### TurnDetectionOptions
TurnDetectionOptions configures turn detection: deciding, at a pause of the caller, whether the caller has finished the turn. Exactly one turn detector is chosen by <code>oneof_turn_detector</code>; the fields outside it apply to every detector.

Precedence for every field: the request config's value (<code>TranscribeRequestConfig.utterance_detection.turn_detection</code>), then the pipeline config's value (<code>StreamingSpeechRecognition.turn_detection</code>), then the server's configured value. When the request config chooses a different detector than the pipeline config, the request config's detector is used with only its own fields: none of the pipeline config's detector fields carry over.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| active | [bool](#bool) | optional | Optional. Indicates if the turn-detection feature is active. |
| full_utterance_deployment | [bool](#bool) | optional | Optional. Whether to transcribe the whole utterance when the end of a turn is detected. It increases the accuracy of the transcription at the cost of speed. If deactivated, only the audio after the last short silence is transcribed and the transcriptions of the short audio chunks between silences are concatenated. |
| turn_detection_system_prompt | [string](#string) | optional | **Deprecated.** Optional. Deprecated in favour of <code>turn_detection_chat_llm_options.system_prompt</code>, but still honoured so that configurations written for ondewo-s2t-api 7.5.0 and earlier keep working unchanged. Read only when <code>oneof_turn_detector</code> is not set. |
| turn_detection_user_prompt | [string](#string) | optional | **Deprecated.** Optional. Deprecated in favour of <code>turn_detection_chat_llm_options.user_prompt</code>, but still honoured. Read only when <code>oneof_turn_detector</code> is not set. |
| turn_detection_llm_openai_options | [OpenaiLlmOptions](#ondewo.s2t.OpenaiLlmOptions) | optional | **Deprecated.** Optional. Deprecated in favour of <code>oneof_turn_detector</code>, but still honoured. Read only when <code>oneof_turn_detector</code> is not set; its <code>model</code> then selects the detector by its name, as before <code>oneof_turn_detector</code> existed: a name starting with <code>pipecat-smart-turn</code> selects pipecat Smart Turn, one starting with <code>ondewo-s2t-model-de-vad-tsd-ondewo-qwen3</code> the ONDEWO German turn-detection model, one starting with <code>ondewo-s2t-model-de-fusion-turn-detection</code> the ONDEWO German fusion turn detector, and any other name a chat LLM or an end-of-utterance LLM. A name starting with <code>pipecat-</code> or <code>ondewo-s2t-model-</code> that matches none of these is refused with INVALID_ARGUMENT. On this path every detector-specific value is the server's configured value. |
| incomplete_max_silence_seconds | [float](#float) | optional | Optional. Seconds of silence after an utterance judged NOT finished before it is finished anyway, valid range: 0 - 4. The server raises a value below the voice activity detection's <code>min_duration_off</code> to it. Unset = the server's configured value (default: the <code>min_duration_off</code> in use). Applies to every "not finished" verdict, whichever detector gave it, including a verdict that did not arrive in time. |
| turn_detection_conversation_context | [TurnDetectionConversationContext](#ondewo.s2t.TurnDetectionConversationContext) | optional | Optional. The latest turns of the conversation before the caller's utterance under evaluation, handed to the end-of-utterance LLM as preceding chat turns so that it can judge the utterance against what was said before, e.g. a bare number answering a question for a number. Kept outside <code>oneof_turn_detector</code> because it is conversation data, not detector configuration: the server keeps it per stream, a request whose turn detection carries this field replaces it, an empty wrapper (no turns) clears it, and a request without it keeps it. That is why it is a wrapper: the server merges request configs per whole top-level field, so a field it did not store itself could not survive a later request that carries turn detection without it. The server caps the number of turns and the length of each turn. Unset or empty: the utterance is judged alone. Read only by <code>turn_detection_end_of_utterance_llm_options</code>; ignored by every other detector. Honoured only in a request config; ignored in a pipeline config, where a per-stream context has no meaning. |
| turn_detection_chat_llm_options | [TurnDetectionChatLlmOptions](#ondewo.s2t.TurnDetectionChatLlmOptions) |  | A chat LLM asked, with a prompt, whether the caller has finished the turn. |
| turn_detection_end_of_utterance_llm_options | [TurnDetectionEndOfUtteranceLlmOptions](#ondewo.s2t.TurnDetectionEndOfUtteranceLlmOptions) |  | An end-of-utterance LLM (LiveKit-shaped) that scores the probability of the end-of-utterance token. |
| turn_detection_ondewo_de_options | [TurnDetectionOndewoDeOptions](#ondewo.s2t.TurnDetectionOndewoDeOptions) |  | The ONDEWO German turn-detection model: the turn's text and timing, served by vLLM. |
| turn_detection_ondewo_de_fusion_options | [TurnDetectionOndewoDeFusionOptions](#ondewo.s2t.TurnDetectionOndewoDeFusionOptions) |  | The ONDEWO German fusion turn detector: the ONDEWO German text model on vLLM plus acoustic heads on Triton, combined into one end-of-turn probability. |
| turn_detection_pipecat_smart_turn_options | [TurnDetectionPipecatSmartTurnOptions](#ondewo.s2t.TurnDetectionPipecatSmartTurnOptions) |  | pipecat Smart Turn v3.2: audio only, served by Triton. |






<a name="ondewo.s2t.TurnDetectionPipecatSmartTurnOptions"></a>

### TurnDetectionPipecatSmartTurnOptions
TurnDetectionPipecatSmartTurnOptions configures pipecat Smart Turn v3.2 as the turn detector. It judges the turn from the caller's audio alone and is served by Triton.

Model: <a href="https://github.com/pipecat-ai/smart-turn">pipecat Smart Turn</a>


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| model_name | [string](#string) | optional | Optional. Full name of the Triton model. Unset = the server's configured value (default: <code>ondewo-s2t-model-multi-turn-detection-pipecat-smart-turn-3.2-onnx-triton</code>). |
| triton_server_host | [string](#string) | optional | Optional. Host name of the Triton inference server that serves the model, as <code>Pyannote.triton_server_host</code>. Unset = the server's configured value. The connection uses the server's Triton client TLS settings. |
| triton_server_port | [int64](#int64) | optional | Optional. Port of the Triton inference server that serves the model, as <code>Pyannote.triton_server_port</code>. Unset = the server's configured value. |
| max_audio_seconds | [float](#float) | optional | Optional. Seconds of the caller's audio, ending at the decision moment, that the model hears; valid range: 1 - 8. Shorter audio is left-padded with silence to 8 s, as the model was trained. Unset = the server's configured value (default: 8). |
| timeout_seconds | [float](#float) | optional | Optional. Seconds to wait for Triton's answer, valid range: greater than 0, at most 5. A turn whose verdict does not arrive in time is judged not finished and waits for <code>TurnDetectionOptions.incomplete_max_silence_seconds</code>. Unset = the server's configured value (default: 0.2). |
| end_of_turn_probability_threshold | [float](#float) | optional | Optional. The end-of-turn probability Smart Turn must report for the caller to be taken to have finished the turn, valid range: 0 - 1. A turn below it is judged not finished and waits for <code>TurnDetectionOptions.incomplete_max_silence_seconds</code>. Unset = the server's configured value (default: 0.5). Precedence: the request config's value, then the pipeline config's value, then the server's configured value. |






<a name="ondewo.s2t.UtteranceDetectionOptions"></a>

### UtteranceDetectionOptions
Configuration of the options to detect utterances


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| transcribe_not_final | [bool](#bool) |  | Return also immediate transcription results (non-final transcriptions of an utterance while it is still being spoken). Unset: the pipeline's <code>StreamingSpeechRecognition.transcribe_not_final</code>, then the server default, which is now <code>true</code>; an explicit <code>false</code> opts this request out of non-final results. |
| next_chunk_timeout | [float](#float) |  | if time between audio chunks exceeds next_chunk_timeout, stream will be stopped |
| turn_detection | [TurnDetectionOptions](#ondewo.s2t.TurnDetectionOptions) |  | The turn detection options |
| min_audio_chunk_size | [int64](#int64) | optional | Optional. The processing chunk of THIS stream, in samples at the pipeline's sampling rate: the server buffers the incoming audio until it holds this many samples and only then runs the voice-activity search, the sliding transcription and the turn detector, so it is the cadence at which an utterance can end (8000 samples at 16 kHz = 0.5 s; 1600 = 0.1 s). Overrides <code>StreamingSpeechRecognition.min_audio_chunk_size</code> of the pipeline config for this stream only. Allowed: 320 - 32000 (20 ms - 2 s at 16 kHz); a smaller chunk costs proportionally more voice-activity and transcription requests. Read from the first request of a stream that carries it; a later request cannot change a running stream's chunk. Unset: the pipeline's value. |
| transcribe_not_final_period_seconds | [float](#float) | optional | Optional. The minimum new audio, in seconds, between two non-final transcriptions of an utterance (the partial-transcription cadence; applies only while <code>transcribe_not_final</code> is in force). Overrides <code>StreamingSpeechRecognition.transcribe_not_final_period_seconds</code> of the pipeline config and the server setting <code>ONDEWO_S2T_INFERENCE_SLIDING_PERIOD_OF_TRANSCRIPT</code> for this request only. Allowed: (0, 5]; a shorter period costs proportionally more transcription requests. The server checks the period once per processing chunk, so the effective cadence is rounded up to whole <code>min_audio_chunk_size</code> chunks. Unset: the pipeline's value, then the server setting. |






<a name="ondewo.s2t.VoiceActivityDetection"></a>

### VoiceActivityDetection
VoiceActivityDetection contains information about voice activity detection settings.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| active | [string](#string) |  | Deprecated in favour of <code>vad_method</code>, but still honoured so that configurations written before that field existed keep working unchanged. One of &apos;pyannote&apos; or &apos;silero&apos;. Read only when <code>vad_method</code> is <code>VAD_METHOD_UNSPECIFIED</code>. |
| sampling_rate | [int64](#int64) |  | Sampling rate for voice activity detection. |
| pyannote | [Pyannote](#ondewo.s2t.Pyannote) |  | Configuration for the Pyannote model. Read when Pyannote is the resolved VAD or TSD method. |
| silero | [Silero](#ondewo.s2t.Silero) |  | Configuration for the Silero model. Read when Silero is the resolved VAD method. |
| wespeaker_tsd | [WespeakerTsd](#ondewo.s2t.WespeakerTsd) |  | Configuration for WeSpeaker target-speaker detection. Read when WeSpeaker is the resolved TSD method. |
| vad_method | [VadMethod](#ondewo.s2t.VadMethod) |  | Which model splits the stream into utterances. Takes precedence over <code>active</code>; leave unset to keep using <code>active</code>. |
| tsd_method | [TsdMethod](#ondewo.s2t.TsdMethod) |  | Which model decides whether an utterance came from the main speaker. Independent of <code>vad_method</code>, except that <code>TSD_METHOD_PYANNOTE</code> requires Pyannote to also be the active VAD. Leave unset to keep the behaviour of older configurations. |






<a name="ondewo.s2t.Wav2Vec"></a>

### Wav2Vec
Wav2Vec contains information about the Wav2Vec model.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| model_path | [string](#string) |  | Path to the model. |
| use_gpu | [bool](#bool) |  | Indicates if GPU is used. |






<a name="ondewo.s2t.Wav2VecTriton"></a>

### Wav2VecTriton
Wav2VecTriton contains information about the Wav2Vec model using Triton.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| processor_path | [string](#string) |  | Path to the processor. |
| triton_model_name | [string](#string) |  | Name of the Triton model. |
| triton_model_version | [string](#string) |  | Version of the Triton model. |
| check_status_timeout | [int64](#int64) |  | Timeout for checking model status. |
| triton_server_host | [string](#string) |  | Host name of triton inference server that serves the Wav2VecTriton model |
| triton_server_port | [int64](#int64) |  | Port number of triton inference server that serves the Wav2VecTriton model |






<a name="ondewo.s2t.WespeakerTsd"></a>

### WespeakerTsd
WespeakerTsd contains configuration for the WeSpeaker target-speaker detection (TSD) model. Given a reference speaker embedding, it decides whether a newly detected utterance was spoken by the same person, so that speech from a different speaker (e.g. background noise, crosstalk, or a barge-in) can be rejected.

Library: <a href="https://huggingface.co/pyannote/wespeaker-voxceleb-resnet34-LM">wespeaker-voxceleb-resnet34-LM</a>


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| active | [bool](#bool) |  | Indicates if target-speaker detection is active. |
| model_name | [string](#string) |  | Full name of the WeSpeaker model. |
| triton_server_host | [string](#string) |  | Host name of triton inference server that serves the WeSpeaker model |
| triton_server_port | [int64](#int64) |  | Port number of triton inference server that serves the WeSpeaker model |
| similarity_threshold | [float](#float) | optional | Cosine similarity, in [-1, 1], above which a candidate utterance is judged to come from the same speaker as the reference. Optional, and explicitly so: 0 sits in the middle of the valid range, and without presence tracking it would be indistinguishable from an unset field. |
| min_audio_length | [float](#float) | optional | Utterances shorter than this many seconds carry too little speaker information to judge, and are treated as undecided rather than rejected. Optional for the same reason as <code>similarity_threshold</code>: 0 means &apos;judge every utterance, however short&apos;. |
| reference_max_length | [float](#float) |  | The reference audio is cropped to its most recent this-many seconds before being embedded. |






<a name="ondewo.s2t.Whisper"></a>

### Whisper
Whisper contains information about the Whisper model.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| model_path | [string](#string) |  | Path to the model. |
| use_gpu | [bool](#bool) |  | Indicates if GPU is used. |
| language | [string](#string) |  | Default language of the model. |
| task | [string](#string) |  | Default task of the model. |






<a name="ondewo.s2t.WhisperTriton"></a>

### WhisperTriton
WhisperTriton contains information about the Whisper model using Triton.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| processor_path | [string](#string) |  | Path to the processor. |
| triton_model_name | [string](#string) |  | Name of the Triton model. |
| triton_model_version | [string](#string) |  | Version of the Triton model. |
| check_status_timeout | [int64](#int64) |  | Timeout for checking model status. |
| language | [string](#string) |  | Default language of the model. |
| task | [string](#string) |  | Default task of the model. E.g., transcribe, translate, etc. |
| triton_server_host | [string](#string) |  | Host name of triton inference server that serves the WhisperTriton model |
| triton_server_port | [int64](#int64) |  | Port number of triton inference server that serves the WhisperTriton model |






<a name="ondewo.s2t.WordAlternative"></a>

### WordAlternative
The word alternative message


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| word | [string](#string) |  | The recognized word corresponding to this set of information. |
| confidence | [float](#float) |  | The corresponding confidence score to the alternative word. |






<a name="ondewo.s2t.WordDetail"></a>

### WordDetail
WordDetail provides word-specific information for recognized words.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| start_time | [float](#float) |  | The start time of the spoken word relative to the beginning of the audio. The accuracy of the time offset can vary, and this is an experimental feature. |
| end_time | [float](#float) |  | The end time of the spoken word relative to the beginning of the audio. The accuracy of the time offset can vary, and this is an experimental feature. |
| word | [string](#string) |  | The recognized word corresponding to this set of information. |
| confidence | [float](#float) |  | The corresponding confidence score to the word. |
| word_alternatives | [WordAlternative](#ondewo.s2t.WordAlternative) | repeated | List of alternative words and confidence scores of each. |





 <!-- end messages -->


<a name="ondewo.s2t.Decoding"></a>

### Decoding
The decoding configuration

| Name | Number | Description |
| ---- | ------ | ----------- |
| DEFAULT | 0 | decoding will be defined by the pipeline config |
| GREEDY | 1 | greedy decoding will be used independently on pipeline config |
| BEAM_SEARCH_WITH_LM | 2 | beam search will be used independently on pipeline config |
| BEAM_SEARCH | 3 | beam search without LM head, to configure decoding mode for seq2seq models. |



<a name="ondewo.s2t.InferenceBackend"></a>

### InferenceBackend
The inference backend configuration

| Name | Number | Description |
| ---- | ------ | ----------- |
| INFERENCE_BACKEND_UNKNOWN | 0 | Not set |
| INFERENCE_BACKEND_PYTORCH | 1 | Run pytorch model |
| INFERENCE_BACKEND_FLAX | 2 | Run flax model |
| INFERENCE_BACKEND_CLOUD_SERVICE_AMAZON | 3 | Run Amazon S2T cloud service |
| INFERENCE_BACKEND_CLOUD_SERVICE_DEEPGRAM | 4 | Run Deepgram S2T cloud service |
| INFERENCE_BACKEND_CLOUD_SERVICE_GOOGLE | 5 | Run Google S2T cloud service |
| INFERENCE_BACKEND_CLOUD_SERVICE_MICROSOFT | 6 | Run Microsoft Azure S2T cloud service |



<a name="ondewo.s2t.ReasoningEffort"></a>

### ReasoningEffort
Effort level for reasoning models (e.g., o1, o3). Controls the trade-off between speed and quality.

| Name | Number | Description |
| ---- | ------ | ----------- |
| REASONING_EFFORT_UNSPECIFIED | 0 | Unspecified reasoning effort. |
| REASONING_EFFORT_MINIMAL | 1 | Minimal reasoning effort. |
| REASONING_EFFORT_LOW | 2 | Low reasoning effort. |
| REASONING_EFFORT_MEDIUM | 3 | Medium reasoning effort. |
| REASONING_EFFORT_HIGH | 4 | High reasoning effort. |



<a name="ondewo.s2t.ServiceTier"></a>

### ServiceTier
Latency tier to use for processing an OpenAI request. Affects cost and throughput.

| Name | Number | Description |
| ---- | ------ | ----------- |
| SERVICE_TIER_UNSPECIFIED | 0 | Unspecified service tier. |
| SERVICE_TIER_AUTO | 1 | Auto service tier. |
| SERVICE_TIER_DEFAULT | 2 | Default service tier. |
| SERVICE_TIER_FLEX | 3 | Flex service tier. |
| SERVICE_TIER_SCALE | 4 | Scale service tier. |
| SERVICE_TIER_PRIORITY | 5 | Priority service tier. |



<a name="ondewo.s2t.TsdMethod"></a>

### TsdMethod
TsdMethod selects the model used for target-speaker detection (TSD): deciding whether a newly detected utterance came from the main speaker of the call, so that speech from anyone else (crosstalk, background speakers, barge-in) can be rejected.

| Name | Number | Description |
| ---- | ------ | ----------- |
| TSD_METHOD_UNSPECIFIED | 0 | No explicit choice. TSD then follows the behaviour of older configurations that predate this field, which is keyed on the active VAD: Pyannote whenever Pyannote is the VAD, since its segmentation model doubles as a speaker filter; otherwise WeSpeaker if <code>wespeaker_tsd.active</code> is set; otherwise no TSD at all. Note that <code>wespeaker_tsd.active</code> is deliberately not consulted on the Pyannote path, because it was never consulted there before this field existed. |
| TSD_METHOD_NONE | 1 | Disable target-speaker detection. Every detected utterance is transcribed, whoever spoke it. |
| TSD_METHOD_PYANNOTE | 2 | Reuse the Pyannote segmentation model, which distinguishes speakers in addition to detecting speech. Available only when Pyannote is also the active VAD. |
| TSD_METHOD_WESPEAKER | 3 | Use the dedicated WeSpeaker embedding model, configured by <code>VoiceActivityDetection.wespeaker_tsd</code>. Works with any VAD. |



<a name="ondewo.s2t.TurnDecision.Outcome"></a>

### TurnDecision.Outcome
What the server decided.

| Name | Number | Description |
| ---- | ------ | ----------- |
| OUTCOME_UNSPECIFIED | 0 | Unspecified. Never sent. |
| OUTCOME_NOT_FINISHED | 1 | Not final: the turn detector judged the turn not finished. The utterance stays open until the caller speaks again or the silence reaches <code>TurnDetectionOptions.incomplete_max_silence_seconds</code>. |
| OUTCOME_NO_VERDICT | 2 | Not final: the turn detector gave no usable verdict (unreachable, too late or an unusable answer), which counts as not finished. |
| OUTCOME_DICTATION_GUARD | 3 | Not final: the text stops in the middle of a dictated value (a number, an IBAN, ...), so the turn counts as not finished without asking the turn detector. |
| OUTCOME_HOLD_UNCERTAIN | 4 | Not final: the turn detector judged the turn finished, but with a probability inside a hold band, so the utterance is held for the band's silence before it is committed. |
| OUTCOME_HOLD_MIN_DELAY | 5 | Not final: the turn detector judged the turn finished, committed only after the minimum endpointing delay of silence. |
| OUTCOME_FINISHED | 6 | Final: the turn detector judged the turn finished. |
| OUTCOME_HOLD_ELAPSED | 7 | Final: a hold (<code>OUTCOME_HOLD_UNCERTAIN</code>, <code>OUTCOME_HOLD_MIN_DELAY</code>) ran out in silence. |
| OUTCOME_SILENCE_LIMIT | 8 | Final: after a turn kept open as not finished, the silence reached <code>TurnDetectionOptions.incomplete_max_silence_seconds</code>. |
| OUTCOME_END_OF_SPEECH | 9 | Final: the voice activity detection found the end of speech (<code>min_duration_off</code> of silence) and no turn detector was asked: there is no turn detection on the stream (<code>turn_detector</code> is <code>TURN_DETECTOR_UNSPECIFIED</code>), or the audio after the last partial window was too short or too quiet to judge. |
| OUTCOME_MAX_UTTERANCE_DURATION | 10 | Final: the utterance reached the server's maximum utterance duration. |
| OUTCOME_END_OF_STREAM | 11 | Final: the stream ended during the utterance. |



<a name="ondewo.s2t.TurnDecision.TurnDetector"></a>

### TurnDecision.TurnDetector
The turn detector of the stream (the variant of <code>TurnDetectionOptions.oneof_turn_detector</code> in use).

| Name | Number | Description |
| ---- | ------ | ----------- |
| TURN_DETECTOR_UNSPECIFIED | 0 | No turn detection on this stream. |
| TURN_DETECTOR_CHAT_LLM | 1 | <code>TurnDetectionOptions.turn_detection_chat_llm_options</code> |
| TURN_DETECTOR_END_OF_UTTERANCE_LLM | 2 | <code>TurnDetectionOptions.turn_detection_end_of_utterance_llm_options</code> |
| TURN_DETECTOR_ONDEWO_DE | 3 | <code>TurnDetectionOptions.turn_detection_ondewo_de_options</code> |
| TURN_DETECTOR_ONDEWO_DE_FUSION | 4 | <code>TurnDetectionOptions.turn_detection_ondewo_de_fusion_options</code> |
| TURN_DETECTOR_PIPECAT_SMART_TURN | 5 | <code>TurnDetectionOptions.turn_detection_pipecat_smart_turn_options</code> |



<a name="ondewo.s2t.TurnDetectionContextTurn.Role"></a>

### TurnDetectionContextTurn.Role
Who spoke the turn.

| Name | Number | Description |
| ---- | ------ | ----------- |
| ROLE_UNSPECIFIED | 0 | Unspecified role. The server ignores a turn without a role. |
| ROLE_USER | 1 | The caller, i.e. the speaker whose turns are detected. |
| ROLE_ASSISTANT | 2 | The voice assistant. Its text is what the caller HEARD, i.e. the spoken prefix of an interrupted utterance. |



<a name="ondewo.s2t.VadMethod"></a>

### VadMethod
VadMethod selects the model used to split the audio stream into utterances.

| Name | Number | Description |
| ---- | ------ | ----------- |
| VAD_METHOD_UNSPECIFIED | 0 | No explicit choice. The method is then taken from the legacy <code>VoiceActivityDetection.active</code> string, and from Pyannote if that is empty too. |
| VAD_METHOD_PYANNOTE | 1 | Use the Pyannote segmentation model, configured by <code>VoiceActivityDetection.pyannote</code>. |
| VAD_METHOD_SILERO | 2 | Use the Silero model, configured by <code>VoiceActivityDetection.silero</code>. |



<a name="ondewo.s2t.Verbosity"></a>

### Verbosity
Verbosity level for the response output.

| Name | Number | Description |
| ---- | ------ | ----------- |
| VERBOSITY_UNSPECIFIED | 0 | Unspecified verbosity. |
| VERBOSITY_LOW | 1 | Low verbosity. |
| VERBOSITY_MEDIUM | 2 | Medium verbosity. |
| VERBOSITY_HIGH | 3 | High verbosity. |


 <!-- end enums -->

 <!-- end HasExtensions -->


<a name="ondewo.s2t.Speech2Text"></a>

### Speech2Text
Speech-to-text service

| Method Name | Request Type | Response Type | Description |
| ----------- | ------------ | ------------- | ------------|
| TranscribeFile | [TranscribeFileRequest](#ondewo.s2t.TranscribeFileRequest) | [TranscribeFileResponse](#ondewo.s2t.TranscribeFileResponse) | <p>Transcribes an audio file</p> |
| TranscribeStream | [TranscribeStreamRequest](#ondewo.s2t.TranscribeStreamRequest) stream | [TranscribeStreamResponse](#ondewo.s2t.TranscribeStreamResponse) stream | <p>Transcribes an audio stream.</p> |
| GetS2tPipeline | [S2tPipelineId](#ondewo.s2t.S2tPipelineId) | [Speech2TextConfig](#ondewo.s2t.Speech2TextConfig) | <p>Gets a speech to text pipeline corresponding to the id specified in <code>S2tPipelineId</code>. If no corresponding id is found, raises <code>ModuleNotFoundError</code> in server.</p> |
| CreateS2tPipeline | [Speech2TextConfig](#ondewo.s2t.Speech2TextConfig) | [S2tPipelineId](#ondewo.s2t.S2tPipelineId) | <p>Creates a new speech to text pipeline from a <code>Speech2TextConfig</code> and registers the new pipeline in the server.</p> |
| DeleteS2tPipeline | [S2tPipelineId](#ondewo.s2t.S2tPipelineId) | [.google.protobuf.Empty](#google.protobuf.Empty) | <p>Deletes a pipeline corresponding to the id parsed in <code>S2tPipelineId</code>. If no corresponding id is found, raises <code>ModuleNotFoundError</code> in server.</p> |
| UpdateS2tPipeline | [Speech2TextConfig](#ondewo.s2t.Speech2TextConfig) | [.google.protobuf.Empty](#google.protobuf.Empty) | <p>Updates a pipeline with the id specified in <code>Speech2TextConfig</code> with the new config. If no corresponding id is found, raises <code>ModuleNotFoundError</code> in server.</p> |
| ListS2tPipelines | [ListS2tPipelinesRequest](#ondewo.s2t.ListS2tPipelinesRequest) | [ListS2tPipelinesResponse](#ondewo.s2t.ListS2tPipelinesResponse) | <p>Lists all speech to text pipelines.</p> |
| ListS2tLanguages | [ListS2tLanguagesRequest](#ondewo.s2t.ListS2tLanguagesRequest) | [ListS2tLanguagesResponse](#ondewo.s2t.ListS2tLanguagesResponse) | <p>Returns a message containing a list of all languages for which there exist pipelines.</p> |
| ListS2tDomains | [ListS2tDomainsRequest](#ondewo.s2t.ListS2tDomainsRequest) | [ListS2tDomainsResponse](#ondewo.s2t.ListS2tDomainsResponse) | <p>Returns a message containing a list of all domains for which there exist pipelines.</p> |
| GetServiceInfo | [.google.protobuf.Empty](#google.protobuf.Empty) | [S2tGetServiceInfoResponse](#ondewo.s2t.S2tGetServiceInfoResponse) | <p>Returns a message containing the version of the running speech to text server.</p> |
| ListS2tLanguageModels | [ListS2tLanguageModelsRequest](#ondewo.s2t.ListS2tLanguageModelsRequest) | [ListS2tLanguageModelsResponse](#ondewo.s2t.ListS2tLanguageModelsResponse) | <p>Given a list of pipeline ids, returns a list of <code>LanguageModelPipelineId</code> messages containing the pipeline id and a list of the language models loaded in the pipeline.</p> |
| CreateUserLanguageModel | [CreateUserLanguageModelRequest](#ondewo.s2t.CreateUserLanguageModelRequest) | [.google.protobuf.Empty](#google.protobuf.Empty) | <p>Create a user language model.</p> |
| DeleteUserLanguageModel | [DeleteUserLanguageModelRequest](#ondewo.s2t.DeleteUserLanguageModelRequest) | [.google.protobuf.Empty](#google.protobuf.Empty) | <p>Delete a user language model.</p> |
| AddDataToUserLanguageModel | [AddDataToUserLanguageModelRequest](#ondewo.s2t.AddDataToUserLanguageModelRequest) | [.google.protobuf.Empty](#google.protobuf.Empty) | <p>Add data to a user language model.</p> |
| TrainUserLanguageModel | [TrainUserLanguageModelRequest](#ondewo.s2t.TrainUserLanguageModelRequest) | [.google.protobuf.Empty](#google.protobuf.Empty) | <p>Train a user language model.</p> |
| ListS2tNormalizationPipelines | [ListS2tNormalizationPipelinesRequest](#ondewo.s2t.ListS2tNormalizationPipelinesRequest) | [ListS2tNormalizationPipelinesResponse](#ondewo.s2t.ListS2tNormalizationPipelinesResponse) | <p>Retrieves a list of normalization pipelines based on specific requirements.</p> |

 <!-- end services -->



## Scalar Value Types

| .proto Type | Notes | C++ | Java | Python | Go | C# | PHP | Ruby |
| ----------- | ----- | --- | ---- | ------ | -- | -- | --- | ---- |
| <a name="double" /> double |  | double | double | float | float64 | double | float | Float |
| <a name="float" /> float |  | float | float | float | float32 | float | float | Float |
| <a name="int32" /> int32 | Uses variable-length encoding. Inefficient for encoding negative numbers – if your field is likely to have negative values, use sint32 instead. | int32 | int | int | int32 | int | integer | Bignum or Fixnum (as required) |
| <a name="int64" /> int64 | Uses variable-length encoding. Inefficient for encoding negative numbers – if your field is likely to have negative values, use sint64 instead. | int64 | long | int/long | int64 | long | integer/string | Bignum |
| <a name="uint32" /> uint32 | Uses variable-length encoding. | uint32 | int | int/long | uint32 | uint | integer | Bignum or Fixnum (as required) |
| <a name="uint64" /> uint64 | Uses variable-length encoding. | uint64 | long | int/long | uint64 | ulong | integer/string | Bignum or Fixnum (as required) |
| <a name="sint32" /> sint32 | Uses variable-length encoding. Signed int value. These more efficiently encode negative numbers than regular int32s. | int32 | int | int | int32 | int | integer | Bignum or Fixnum (as required) |
| <a name="sint64" /> sint64 | Uses variable-length encoding. Signed int value. These more efficiently encode negative numbers than regular int64s. | int64 | long | int/long | int64 | long | integer/string | Bignum |
| <a name="fixed32" /> fixed32 | Always four bytes. More efficient than uint32 if values are often greater than 2^28. | uint32 | int | int | uint32 | uint | integer | Bignum or Fixnum (as required) |
| <a name="fixed64" /> fixed64 | Always eight bytes. More efficient than uint64 if values are often greater than 2^56. | uint64 | long | int/long | uint64 | ulong | integer/string | Bignum |
| <a name="sfixed32" /> sfixed32 | Always four bytes. | int32 | int | int | int32 | int | integer | Bignum or Fixnum (as required) |
| <a name="sfixed64" /> sfixed64 | Always eight bytes. | int64 | long | int/long | int64 | long | integer/string | Bignum |
| <a name="bool" /> bool |  | bool | boolean | boolean | bool | bool | boolean | TrueClass/FalseClass |
| <a name="string" /> string | A string must always contain UTF-8 encoded or 7-bit ASCII text. | string | String | str/unicode | string | string | string | String (UTF-8) |
| <a name="bytes" /> bytes | May contain any arbitrary sequence of bytes. | string | ByteString | str | []byte | ByteString | string | String (ASCII-8BIT) |
