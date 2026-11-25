@echo off
REM ============================================================
REM Combined Methods Experiments
REM
REM Method 1: logrobust_neurallog
REM   - Data Processing: LogRobust (Log Parsing + FastText/TF-IDF semantic vectors, 300-dim)
REM   - Model: NeuralLog (Transformer Encoder)
REM   - embeddings=embeddings.json, input_size=300, num_heads=12 (300/12=25)
REM
REM Method 2: neurallog_logrobust
REM   - Data Processing: NeuralLog (Raw log messages + BERT encoding, 768-dim)
REM   - Model: LogRobust (Attention-based Bi-LSTM)
REM   - embeddings=neural, input_size=768
REM
REM Datasets: HDFS (session), BGL (sliding), Thunderbird (sliding), Spirit (sliding)
REM ============================================================

REM ============================================================
REM Method 1: logrobust_neurallog (LogRobust data + NeuralLog Transformer)
REM ============================================================

echo ===== [1/8] logrobust_neurallog on HDFS =====
python main_run.py ^
  --folder=hdfs/ --log_file=HDFS.log --dataset_name=hdfs ^
  --model_name=logrobust_neurallog ^
  --window_type=session --session_level=entry --window_size=0 --step_size=0 ^
  --sample=sliding_window --is_logkey --semantics ^
  --train_size=0.4 --train_ratio=1 --valid_ratio=0.1 --test_ratio=1 ^
  --max_epoch=100 --n_warm_up_epoch=0 --n_epochs_stop=10 ^
  --batch_size=512 --history_size=10 --lr=0.001 --accumulation_step=1 ^
  --input_size=300 --num_heads=12 --num_encoder_layers=1 --dim_feedforward=2048 --transformers_dropout=0.2 ^
  --embeddings=embeddings.json ^
  --output_dir=experimental_results/combined/ ^
  --is_process

echo ===== [2/8] logrobust_neurallog on BGL =====
python main_run.py ^
  --folder=bgl/ --log_file=BGL.log --dataset_name=bgl ^
  --model_name=logrobust_neurallog ^
  --window_type=sliding --session_level=entry --window_size=100 --step_size=100 ^
  --sample=sliding_window --is_logkey --semantics ^
  --train_size=0.8 --train_ratio=1 --valid_ratio=0.1 --test_ratio=1 ^
  --max_epoch=100 --n_warm_up_epoch=0 --n_epochs_stop=10 ^
  --batch_size=512 --history_size=10 --lr=0.001 --accumulation_step=1 ^
  --input_size=300 --num_heads=12 --num_encoder_layers=1 --dim_feedforward=2048 --transformers_dropout=0.2 ^
  --embeddings=embeddings.json ^
  --output_dir=experimental_results/combined/ ^
  --is_process

echo ===== [3/8] logrobust_neurallog on Thunderbird =====
python main_run.py ^
  --folder=tbird/ --log_file=Thunderbird.log --dataset_name=tbird ^
  --model_name=logrobust_neurallog ^
  --window_type=sliding --session_level=entry --window_size=100 --step_size=100 ^
  --sample=sliding_window --is_logkey --semantics ^
  --train_size=0.8 --train_ratio=1 --valid_ratio=0.1 --test_ratio=1 ^
  --max_epoch=100 --n_warm_up_epoch=0 --n_epochs_stop=10 ^
  --batch_size=512 --history_size=10 --lr=0.001 --accumulation_step=1 ^
  --input_size=300 --num_heads=12 --num_encoder_layers=1 --dim_feedforward=2048 --transformers_dropout=0.2 ^
  --embeddings=embeddings.json ^
  --output_dir=experimental_results/combined/ ^
  --is_process

echo ===== [4/8] logrobust_neurallog on Spirit =====
python main_run.py ^
  --folder=spirit/ --log_file=Spirit.log --dataset_name=spirit ^
  --model_name=logrobust_neurallog ^
  --window_type=sliding --session_level=entry --window_size=100 --step_size=100 ^
  --sample=sliding_window --is_logkey --semantics ^
  --train_size=0.8 --train_ratio=1 --valid_ratio=0.1 --test_ratio=1 ^
  --max_epoch=100 --n_warm_up_epoch=0 --n_epochs_stop=10 ^
  --batch_size=512 --history_size=10 --lr=0.001 --accumulation_step=1 ^
  --input_size=300 --num_heads=12 --num_encoder_layers=1 --dim_feedforward=2048 --transformers_dropout=0.2 ^
  --embeddings=embeddings.json ^
  --output_dir=experimental_results/combined/ ^
  --is_process


REM ============================================================
REM Method 2: neurallog_logrobust (NeuralLog data + LogRobust Bi-LSTM+Attention)
REM ============================================================

echo ===== [5/8] neurallog_logrobust on HDFS =====
python main_run.py ^
  --folder=hdfs/ --log_file=HDFS.log --dataset_name=hdfs ^
  --model_name=neurallog_logrobust ^
  --window_type=session --session_level=entry --window_size=0 --step_size=0 ^
  --sample=sliding_window --is_logkey --semantics ^
  --train_size=0.4 --train_ratio=1 --valid_ratio=0.1 --test_ratio=1 ^
  --max_epoch=100 --n_warm_up_epoch=0 --n_epochs_stop=10 ^
  --batch_size=512 --history_size=10 --lr=0.001 --accumulation_step=1 ^
  --input_size=768 --hidden_size=128 --num_layers=2 ^
  --embeddings=neural ^
  --output_dir=experimental_results/combined/ ^
  --is_process

echo ===== [6/8] neurallog_logrobust on BGL =====
python main_run.py ^
  --folder=bgl/ --log_file=BGL.log --dataset_name=bgl ^
  --model_name=neurallog_logrobust ^
  --window_type=sliding --session_level=entry --window_size=100 --step_size=100 ^
  --sample=sliding_window --is_logkey --semantics ^
  --train_size=0.8 --train_ratio=1 --valid_ratio=0.1 --test_ratio=1 ^
  --max_epoch=100 --n_warm_up_epoch=0 --n_epochs_stop=10 ^
  --batch_size=512 --history_size=10 --lr=0.001 --accumulation_step=1 ^
  --input_size=768 --hidden_size=128 --num_layers=2 ^
  --embeddings=neural ^
  --output_dir=experimental_results/combined/ ^
  --is_process

echo ===== [7/8] neurallog_logrobust on Thunderbird =====
python main_run.py ^
  --folder=tbird/ --log_file=Thunderbird.log --dataset_name=tbird ^
  --model_name=neurallog_logrobust ^
  --window_type=sliding --session_level=entry --window_size=100 --step_size=100 ^
  --sample=sliding_window --is_logkey --semantics ^
  --train_size=0.8 --train_ratio=1 --valid_ratio=0.1 --test_ratio=1 ^
  --max_epoch=100 --n_warm_up_epoch=0 --n_epochs_stop=10 ^
  --batch_size=512 --history_size=10 --lr=0.001 --accumulation_step=1 ^
  --input_size=768 --hidden_size=128 --num_layers=2 ^
  --embeddings=neural ^
  --output_dir=experimental_results/combined/ ^
  --is_process

echo ===== [8/8] neurallog_logrobust on Spirit =====
python main_run.py ^
  --folder=spirit/ --log_file=Spirit.log --dataset_name=spirit ^
  --model_name=neurallog_logrobust ^
  --window_type=sliding --session_level=entry --window_size=100 --step_size=100 ^
  --sample=sliding_window --is_logkey --semantics ^
  --train_size=0.8 --train_ratio=1 --valid_ratio=0.1 --test_ratio=1 ^
  --max_epoch=100 --n_warm_up_epoch=0 --n_epochs_stop=10 ^
  --batch_size=512 --history_size=10 --lr=0.001 --accumulation_step=1 ^
  --input_size=768 --hidden_size=128 --num_layers=2 ^
  --embeddings=neural ^
  --output_dir=experimental_results/combined/ ^
  --is_process

echo.
echo ===== All 8 experiments completed =====
echo Results saved in experimental_results/combined/
pause
